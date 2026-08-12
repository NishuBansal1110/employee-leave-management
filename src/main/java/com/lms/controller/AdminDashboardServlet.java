package com.lms.controller;

import com.lms.dao.LeaveRequestDAO;
import com.lms.model.LeaveRequest;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String searchName = request.getParameter("searchName");
        String statusFilter = request.getParameter("status");
        String typeFilter = request.getParameter("leaveTypeId");
        String startDate = request.getParameter("startDate");
        String endDate = request.getParameter("endDate");

        // Make filter parameters persistent in request attributes
        request.setAttribute("searchName", searchName);
        request.setAttribute("statusFilter", statusFilter);
        request.setAttribute("typeFilter", typeFilter);
        request.setAttribute("startDate", startDate);
        request.setAttribute("endDate", endDate);

        List<LeaveRequest> requests = leaveRequestDAO.getAllLeaveRequests(
                searchName, statusFilter, typeFilter, startDate, endDate
        );

        request.setAttribute("leaveRequests", requests);
        request.getRequestDispatcher("/admin-dashboard.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
