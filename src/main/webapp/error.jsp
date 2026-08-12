<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lms.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    String errorMsg = (String) request.getAttribute("errorMessage");
    if (errorMsg == null) {
        errorMsg = "An unexpected error occurred.";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Leave Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body style="background-color: var(--bg-color);">
    <div class="auth-wrapper">
        <div class="auth-container" style="text-align: center;">
            <div class="auth-card fade-in">
                <div class="auth-header">
                    <div class="logo-serif" style="margin-bottom: 12px; font-size: 28px; color: var(--error-color);">LMS Portal</div>
                    <h1>Access Issue</h1>
                    <p>Something went wrong with your request</p>
                </div>
                
                <div class="alert alert-danger" style="justify-content: center; margin-bottom: 24px;">
                    <i data-lucide="alert-triangle" style="width: 18px; height: 18px; flex-shrink: 0;"></i>
                    <span><%= errorMsg %></span>
                </div>
                
                <% if (loggedInUser != null) { %>
                    <% if ("ADMIN".equals(loggedInUser.getRole())) { %>
                        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary" style="width: 100%;">
                            <i data-lucide="arrow-left" style="width: 16px; height: 16px;"></i> Return to Dashboard
                        </a>
                    <% } else { %>
                        <a href="${pageContext.request.contextPath}/employee-dashboard.jsp" class="btn btn-primary" style="width: 100%;">
                            <i data-lucide="arrow-left" style="width: 16px; height: 16px;"></i> Return to Dashboard
                        </a>
                    <% } %>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary" style="width: 100%;">
                        <i data-lucide="log-in" style="width: 16px; height: 16px;"></i> Go to Sign In
                    </a>
                <% } %>
            </div>
        </div>
    </div>
    
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
