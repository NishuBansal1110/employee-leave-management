package com.lms.controller;

import com.lms.dao.LeaveRequestDAO;
import com.lms.model.LeaveRequest;
import com.lms.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.time.temporal.ChronoUnit;
import java.util.Map;

@WebServlet("/apply-leave")
public class ApplyLeaveServlet extends HttpServlet {
    private final LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String leaveTypeIdStr = request.getParameter("leaveTypeId");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        String reason = request.getParameter("reason");

        // Preserve form inputs in case of error
        request.setAttribute("preservedLeaveTypeId", leaveTypeIdStr);
        request.setAttribute("preservedStartDate", startDateStr);
        request.setAttribute("preservedEndDate", endDateStr);
        request.setAttribute("preservedReason", reason);

        // 1. Check empty fields
        if (leaveTypeIdStr == null || leaveTypeIdStr.trim().isEmpty() ||
            startDateStr == null || startDateStr.trim().isEmpty() ||
            endDateStr == null || endDateStr.trim().isEmpty() ||
            reason == null || reason.trim().isEmpty()) {
            
            request.setAttribute("errorMessage", "All form fields are required.");
            request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
            return;
        }

        try {
            int leaveTypeId = Integer.parseInt(leaveTypeIdStr.trim());
            LocalDate start = LocalDate.parse(startDateStr.trim());
            LocalDate end = LocalDate.parse(endDateStr.trim());
            LocalDate today = LocalDate.now();

            // 2. Validate: no past dates
            if (start.isBefore(today)) {
                request.setAttribute("errorMessage", "Start date cannot be in the past.");
                request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
                return;
            }

            // 3. Validate: end date >= start date
            if (end.isBefore(start)) {
                request.setAttribute("errorMessage", "End date must be on or after start date.");
                request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
                return;
            }

            int requestedDays = (int) ChronoUnit.DAYS.between(start, end) + 1;

            // 4. Validate remaining balance
            Map<String, int[]> balances = leaveRequestDAO.getLeaveBalances(user.getUserId());
            String typeName = getLeaveTypeNameById(leaveTypeId);
            int[] balance = balances.get(typeName);

            if (balance != null) {
                int remainingDays = balance[2];
                if (requestedDays > remainingDays) {
                    request.setAttribute("errorMessage", "Insufficient balance for " + typeName + 
                            ". Remaining: " + remainingDays + " days, Requested: " + requestedDays + " days.");
                    request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
                    return;
                }
            } else {
                request.setAttribute("errorMessage", "Invalid leave type specified.");
                request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
                return;
            }

            // Save leave request
            LeaveRequest req = new LeaveRequest();
            req.setUserId(user.getUserId());
            req.setLeaveTypeId(leaveTypeId);
            req.setStartDate(Date.valueOf(start));
            req.setEndDate(Date.valueOf(end));
            req.setReason(reason.trim());

            boolean success = leaveRequestDAO.applyLeave(req);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/leave-history");
            } else {
                request.setAttribute("errorMessage", "Database error occurred while submitting. Please try again.");
                request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
            }

        } catch (NumberFormatException | DateTimeParseException e) {
            request.setAttribute("errorMessage", "Invalid date format or leave type choice.");
            request.getRequestDispatcher("/apply-leave.jsp").forward(request, response);
        }
    }

    private String getLeaveTypeNameById(int id) {
        switch (id) {
            case 1: return "Sick Leave";
            case 2: return "Casual Leave";
            case 3: return "Earned Leave";
            default: return "Unknown";
        }
    }
}
