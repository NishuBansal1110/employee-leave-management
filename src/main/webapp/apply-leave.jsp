<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lms.model.User" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    // Get preserved values
    String leaveTypeId = (String) request.getAttribute("preservedLeaveTypeId");
    String startDate = (String) request.getAttribute("preservedStartDate");
    String endDate = (String) request.getAttribute("preservedEndDate");
    String reason = (String) request.getAttribute("preservedReason");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply for Leave - Leave Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body>
    <div class="dashboard-layout">
        <%-- Sidebar Navigation --%>
        <aside class="sidebar">
            <div class="sidebar-logo">LMS Portal</div>
            
            <div class="user-profile-section">
                <div class="avatar">
                    <%= loggedInUser.getFullName().substring(0, 1).toUpperCase() %>
                </div>
                <div class="profile-details">
                    <div class="profile-name"><%= loggedInUser.getFullName() %></div>
                    <div class="profile-role">Employee</div>
                    <div class="profile-dept"><%= loggedInUser.getDepartment() %></div>
                </div>
            </div>
            
            <ul class="sidebar-menu">
                <li class="sidebar-item">
                    <a href="${pageContext.request.contextPath}/employee-dashboard.jsp">
                        <i data-lucide="home" style="width: 18px; height: 18px;"></i> Dashboard
                    </a>
                </li>
                <li class="sidebar-item active">
                    <a href="${pageContext.request.contextPath}/apply-leave">
                        <i data-lucide="edit-3" style="width: 18px; height: 18px;"></i> Apply for Leave
                    </a>
                </li>
                <li class="sidebar-item">
                    <a href="${pageContext.request.contextPath}/leave-history">
                        <i data-lucide="calendar" style="width: 18px; height: 18px;"></i> Leave History
                    </a>
                </li>
            </ul>
            
            <div class="sidebar-footer">
                <ul class="sidebar-menu">
                    <li class="sidebar-item">
                        <a href="${pageContext.request.contextPath}/logout">
                            <i data-lucide="log-out" style="width: 18px; height: 18px;"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </aside>
        
        <%-- Main Content --%>
        <main class="main-content">
            <div class="content-header">
                <div>
                    <h1>Request Leave Time</h1>
                    <p>Submit a new leave request form for review.</p>
                </div>
            </div>
            
            <div class="grid-sidebar-layout fade-in">
                <%-- Main Form Panel --%>
                <div class="panel" style="border-top: 4px solid var(--accent-1); padding: 40px 32px; margin-bottom: 0;">
                    <%-- Client Side Validation Error --%>
                    <div id="clientErrorMsg" class="alert alert-danger" style="display: none;"></div>
                    
                    <%-- Server Side Validation Error --%>
                    <% if (request.getAttribute("errorMessage") != null) { %>
                        <div class="alert alert-danger">
                            <i data-lucide="alert-circle" style="width: 18px; height: 18px; flex-shrink: 0;"></i>
                            <span><%= request.getAttribute("errorMessage") %></span>
                        </div>
                    <% } %>
                    
                    <form id="applyLeaveForm" action="${pageContext.request.contextPath}/apply-leave" method="post">
                        <div class="form-group">
                            <label class="form-label" for="leaveTypeId">Leave Type</label>
                            <select id="leaveTypeId" name="leaveTypeId" class="form-control" required>
                                <option value="" disabled <%= leaveTypeId == null ? "selected" : "" %>>Choose a leave type</option>
                                <option value="1" <%= "1".equals(leaveTypeId) ? "selected" : "" %>>Sick Leave (12 days/yr max)</option>
                                <option value="2" <%= "2".equals(leaveTypeId) ? "selected" : "" %>>Casual Leave (15 days/yr max)</option>
                                <option value="3" <%= "3".equals(leaveTypeId) ? "selected" : "" %>>Earned Leave (20 days/yr max)</option>
                            </select>
                        </div>
                        
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 8px;">
                            <div class="form-group">
                                <label class="form-label" for="startDate">Start Date</label>
                                <input type="date" id="startDate" name="startDate" class="form-control" required value="<%= startDate != null ? startDate : "" %>">
                            </div>
                            
                            <div class="form-group">
                                <label class="form-label" for="endDate">End Date</label>
                                <input type="date" id="endDate" name="endDate" class="form-control" required value="<%= endDate != null ? endDate : "" %>">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label" for="reason">Reason for Leave</label>
                            <textarea id="reason" name="reason" class="form-control" placeholder="Describe the reason for your time-off request..." required><%= reason != null ? reason : "" %></textarea>
                        </div>
                        
                        <div style="display: flex; gap: 16px; margin-top: 32px;">
                            <button type="submit" class="btn btn-primary" style="flex: 2;">
                                <i data-lucide="send" style="width: 16px; height: 16px;"></i> Submit Request
                            </button>
                            <a href="${pageContext.request.contextPath}/employee-dashboard.jsp" class="btn btn-secondary" style="flex: 1; display: inline-flex; align-items: center; justify-content: center;">Cancel</a>
                        </div>
                    </form>
                </div>
                
                <%-- Side Policy Panel --%>
                <div>
                    <div class="panel" style="padding: 24px;">
                        <h3 style="font-size: 18px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px; font-family: var(--font-heading); font-weight: 600;">
                            <i data-lucide="info" style="color: var(--highlight); width: 20px; height: 20px;"></i> Leave Policy Tips
                        </h3>
                        <ul class="tips-list">
                            <li>
                                <i data-lucide="check-circle" style="width: 16px; height: 16px; color: var(--accent-2); flex-shrink: 0;"></i>
                                <span>Maximum Sick Leave limit: 12 days per calendar year.</span>
                            </li>
                            <li>
                                <i data-lucide="check-circle" style="width: 16px; height: 16px; color: var(--accent-2); flex-shrink: 0;"></i>
                                <span>Maximum Casual Leave limit: 15 days per calendar year.</span>
                            </li>
                            <li>
                                <i data-lucide="check-circle" style="width: 16px; height: 16px; color: var(--accent-2); flex-shrink: 0;"></i>
                                <span>Dates requested must not overlap with any existing requests.</span>
                            </li>
                        </ul>
                        
                        <div style="margin-top: 24px; padding-top: 20px; border-top: 1px solid var(--border-color);">
                            <h4 style="font-size: 13px; font-weight: 600; color: var(--text-primary); margin-bottom: 8px; text-transform: uppercase; letter-spacing: 0.05em;">Request Preview</h4>
                            <div id="liveRequestPreview" style="font-size: 14px; color: var(--text-secondary);">
                                Enter valid start and end dates to calculate the requested duration.
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", () => {
            const start = document.getElementById("startDate");
            const end = document.getElementById("endDate");
            const preview = document.getElementById("liveRequestPreview");
            
            function updatePreview() {
                if (start.value && end.value) {
                    const sDate = new Date(start.value);
                    const eDate = new Date(end.value);
                    sDate.setHours(0,0,0,0);
                    eDate.setHours(0,0,0,0);
                    
                    if (eDate >= sDate) {
                        const diffTime = Math.abs(eDate - sDate);
                        const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24)) + 1;
                        preview.innerHTML = 'You are requesting <strong style="color: var(--accent-1);">' + diffDays + ' ' + (diffDays === 1 ? 'day' : 'days') + '</strong> of leave.';
                    } else {
                        preview.innerHTML = '<span style="color: var(--error-color);">End date must be on or after start date.</span>';
                    }
                } else {
                    preview.innerHTML = "Enter valid start and end dates to calculate the requested duration.";
                }
            }
            
            start.addEventListener("change", updatePreview);
            end.addEventListener("change", updatePreview);
            updatePreview();
        });
    </script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
