package com.lms.filter;

import com.lms.model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String contextPath = httpRequest.getContextPath();
        String requestURI = httpRequest.getRequestURI();
        
        // Strip out the context path to get the relative resource path
        String path = requestURI.substring(contextPath.length());

        // Allow access to static resources, login/register pages and servlets
        boolean isStaticResource = path.startsWith("/css/") || path.startsWith("/js/") || path.startsWith("/images/");
        boolean isAuthPage = path.equals("/index.jsp") || path.equals("/login.jsp") || path.equals("/register.jsp") || path.equals("/") ||
                             path.equals("/login") || path.equals("/register");
        boolean isErrorPage = path.equals("/error.jsp");

        User loggedInUser = (session != null) ? (User) session.getAttribute("user") : null;

        if (loggedInUser != null) {
            // User is logged in. 
            // If they attempt to access login/register pages, redirect them to their respective dashboards
            if (isAuthPage || path.equals("/")) {
                if ("ADMIN".equals(loggedInUser.getRole())) {
                    httpResponse.sendRedirect(contextPath + "/admin/dashboard");
                } else {
                    // Redirect to employee dashboard (which we host at /employee-dashboard.jsp or via a servlet)
                    httpResponse.sendRedirect(contextPath + "/employee-dashboard.jsp");
                }
                return;
            }

            // Enforce Admin only access for /admin/* paths
            if (path.startsWith("/admin/") || path.equals("/admin")) {
                if (!"ADMIN".equals(loggedInUser.getRole())) {
                    // Employee trying to access admin dashboard -> Unauthorized
                    httpRequest.setAttribute("errorMessage", "Access Denied: You do not have permissions to view this page.");
                    httpRequest.getRequestDispatcher("/error.jsp").forward(httpRequest, httpResponse);
                    return;
                }
            }
            
            // Enforce Employee only access for employee actions
            if (path.equals("/apply-leave") || path.equals("/leave-history") || 
                path.equals("/apply-leave.jsp") || path.equals("/leave-history.jsp") || path.equals("/employee-dashboard.jsp")) {
                if (!"EMPLOYEE".equals(loggedInUser.getRole())) {
                    // Admin trying to access employee actions -> redirect to admin dashboard
                    httpResponse.sendRedirect(contextPath + "/admin/dashboard");
                    return;
                }
            }

            // Allow the request to proceed
            chain.doFilter(request, response);
        } else {
            // User is not logged in.
            if (isAuthPage || isStaticResource || isErrorPage) {
                // Allow them to visit login, register, static files or error page
                chain.doFilter(request, response);
            } else {
                // Deny access to secure pages and redirect to login
                httpResponse.sendRedirect(contextPath + "/login.jsp");
            }
        }
    }

    @Override
    public void destroy() {}
}
