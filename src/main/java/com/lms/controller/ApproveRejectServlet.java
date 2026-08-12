package com.lms.controller;

import com.lms.dao.LeaveRequestDAO;
import com.lms.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/action")
public class ApproveRejectServlet extends HttpServlet {
    private final LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        User admin = (User) session.getAttribute("user");
        if (!"ADMIN".equals(admin.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Unauthorized action.");
            return;
        }

        String leaveIdStr = request.getParameter("leaveId");
        String action = request.getParameter("action"); // "approve" or "reject"
        String ajax = request.getParameter("ajax");

        if (leaveIdStr == null || action == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters.");
            return;
        }

        try {
            int leaveId = Integer.parseInt(leaveIdStr.trim());
            String status = null;

            if ("approve".equalsIgnoreCase(action.trim())) {
                status = "APPROVED";
            } else if ("reject".equalsIgnoreCase(action.trim())) {
                status = "REJECTED";
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action.");
                return;
            }

            boolean success = leaveRequestDAO.updateLeaveStatus(leaveId, status, admin.getUserId());

            if ("true".equalsIgnoreCase(ajax)) {
                response.setContentType("application/json");
                response.setCharacterEncoding("UTF-8");
                if (success) {
                    response.getWriter().write("{\"status\":\"success\", \"message\":\"Leave request " + status.toLowerCase() + " successfully.\"}");
                } else {
                    response.getWriter().write("{\"status\":\"error\", \"message\":\"Database update failed.\"}");
                }
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            }

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid leave ID format.");
        }
    }
}
