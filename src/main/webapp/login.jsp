<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In - Leave Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body style="background-color: var(--bg-color);">
    <div class="auth-wrapper">
        <div class="auth-container">
            <div class="auth-card fade-in" style="border-top: 4px solid var(--accent-1);">
                <div class="auth-header">
                    <div class="logo-serif" style="margin-bottom: 12px; font-size: 28px;">LMS Portal</div>
                    <h1>Sign In</h1>
                    <p>Access your employee dashboard</p>
                </div>
                
                <%-- Error & Success Alerts --%>
                <% if (request.getAttribute("errorMessage") != null) { %>
                    <div class="alert alert-danger">
                        <i data-lucide="alert-circle" style="width: 18px; height: 18px; flex-shrink: 0;"></i>
                        <span><%= request.getAttribute("errorMessage") %></span>
                    </div>
                <% } %>
                <% if (request.getAttribute("successMessage") != null) { %>
                    <div class="alert alert-success">
                        <i data-lucide="check-circle" style="width: 18px; height: 18px; flex-shrink: 0;"></i>
                        <span><%= request.getAttribute("successMessage") %></span>
                    </div>
                <% } %>
                
                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="form-group">
                        <label class="form-label" for="email">Email Address</label>
                        <input type="email" id="email" name="email" class="form-control" placeholder="name@lms.com" required value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="password">Password</label>
                        <input type="password" id="password" name="password" class="form-control" placeholder="••••••••" required>
                    </div>
                    
                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 12px;">Sign In</button>
                </form>
                
                <%-- Demo Credentials Box --%>
                <div class="panel" style="padding: 16px; border-radius: var(--radius-sm); background-color: var(--bg-color); margin-top: 24px; border: 1px solid var(--border-color); margin-bottom: 0;">
                    <h3 style="font-size: 14px; margin-bottom: 12px; display: flex; align-items: center; gap: 8px; font-family: var(--font-heading); font-weight: 600;">
                        <i data-lucide="key" style="color: var(--highlight); width: 16px; height: 16px;"></i> Demo Credentials
                    </h3>
                    <ul class="tips-list" style="margin-top: 0; gap: 8px; flex-direction: column;">
                        <li style="font-size: 13px; display: flex; gap: 8px; align-items: center; color: var(--text-secondary);">
                            <i data-lucide="shield" style="width: 14px; height: 14px; color: var(--accent-1); flex-shrink: 0;"></i>
                            <span><strong>Admin:</strong> admin@lms.com / admin123</span>
                        </li>
                        <li style="font-size: 13px; display: flex; gap: 8px; align-items: center; color: var(--text-secondary);">
                            <i data-lucide="user" style="width: 14px; height: 14px; color: var(--accent-2); flex-shrink: 0;"></i>
                            <span><strong>Employee:</strong> jane@lms.com / emp123</span>
                        </li>
                    </ul>
                </div>
                
                <div class="auth-footer">
                    Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Register here</a>
                </div>
            </div>
            
            <div style="text-align: center; margin-top: 24px;">
                <a href="${pageContext.request.contextPath}/index.jsp" style="font-size: 14px; color: var(--text-secondary); display: inline-flex; align-items: center; gap: 6px;">
                    <i data-lucide="arrow-left" style="width: 14px; height: 14px;"></i> Back to homepage
                </a>
            </div>
        </div>
    </div>
    
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
