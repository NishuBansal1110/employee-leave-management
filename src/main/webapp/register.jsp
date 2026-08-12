<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Leave Management System</title>
    <link class="style-link" rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body style="background-color: var(--bg-color);">
    <div class="auth-wrapper">
        <div class="auth-container" style="max-width: 550px;">
            <div class="auth-card fade-in" style="border-top: 4px solid var(--accent-1); padding: 40px 32px;">
                <div class="auth-header">
                    <div class="logo-serif" style="margin-bottom: 12px; font-size: 28px;">LMS Portal</div>
                    <h1>Create Account</h1>
                    <p>Register your employee profile</p>
                </div>
                
                <% if (request.getAttribute("errorMessage") != null) { %>
                    <div class="alert alert-danger">
                        <i data-lucide="alert-circle" style="width: 18px; height: 18px; flex-shrink: 0;"></i>
                        <span><%= request.getAttribute("errorMessage") %></span>
                    </div>
                <% } %>
                
                <form action="${pageContext.request.contextPath}/register" method="post">
                    <%-- Two-Column Grid for Name and Department --%>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 8px;">
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label" for="fullName">Full Name</label>
                            <input type="text" id="fullName" name="fullName" class="form-control" placeholder="Jane Doe" required value="<%= request.getAttribute("fullName") != null ? request.getAttribute("fullName") : "" %>">
                        </div>
                        
                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label" for="department">Department</label>
                            <select id="department" name="department" class="form-control" required>
                                <option value="" disabled <%= request.getAttribute("department") == null ? "selected" : "" %>>Select department</option>
                                <option value="Engineering" <%= "Engineering".equals(request.getAttribute("department")) ? "selected" : "" %>>Engineering</option>
                                <option value="Human Resources" <%= "Human Resources".equals(request.getAttribute("department")) ? "selected" : "" %>>Human Resources</option>
                                <option value="IT Operations" <%= "IT Operations".equals(request.getAttribute("department")) ? "selected" : "" %>>IT Operations</option>
                                <option value="Finance" <%= "Finance".equals(request.getAttribute("department")) ? "selected" : "" %>>Finance</option>
                                <option value="Marketing" <%= "Marketing".equals(request.getAttribute("department")) ? "selected" : "" %>>Marketing</option>
                            </select>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="email">Email Address</label>
                        <input type="email" id="email" name="email" class="form-control" placeholder="jane@lms.com" required value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>">
                        <div class="validation-hint">
                            <i data-lucide="info" style="width: 12px; height: 12px;"></i>
                            <span>Use your organization's email address.</span>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="password">Password</label>
                        <input type="password" id="password" name="password" class="form-control" placeholder="Min. 6 characters" required>
                        <div class="validation-hint">
                            <i data-lucide="shield-alert" style="width: 12px; height: 12px;"></i>
                            <span>Must be at least 6 characters long.</span>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 12px;">Create Account</button>
                </form>
                
                <div class="auth-footer">
                    Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Sign In</a>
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
