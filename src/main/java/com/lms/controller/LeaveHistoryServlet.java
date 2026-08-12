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
import java.util.List;

@WebServlet("/leave-history")
public class LeaveHistoryServlet extends HttpServlet {
    private final LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        List<LeaveRequest> history = leaveRequestDAO.getLeaveHistoryByUserId(user.getUserId());
        
        request.setAttribute("leaveHistory", history);
        request.getRequestDispatcher("/leave-history.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
