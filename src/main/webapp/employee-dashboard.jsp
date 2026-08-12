<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lms.model.User" %>
<%@ page import="com.lms.model.LeaveRequest" %>
<%@ page import="com.lms.dao.LeaveRequestDAO" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();
    Map<String, int[]> balances = leaveRequestDAO.getLeaveBalances(loggedInUser.getUserId());
    
    int[] sick = balances.getOrDefault("Sick Leave", new int[]{12, 0, 12});
    int[] casual = balances.getOrDefault("Casual Leave", new int[]{15, 0, 15});
    int[] earned = balances.getOrDefault("Earned Leave", new int[]{20, 0, 20});
    
    List<LeaveRequest> fullHistory = leaveRequestDAO.getLeaveHistoryByUserId(loggedInUser.getUserId());
    List<LeaveRequest> recentHistory = fullHistory.subList(0, Math.min(3, fullHistory.size()));
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Dashboard - Leave Management System</title>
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
                <li class="sidebar-item active">
                    <a href="${pageContext.request.contextPath}/employee-dashboard.jsp">
                        <i data-lucide="home" style="width: 18px; height: 18px;"></i> Dashboard
                    </a>
                </li>
                <li class="sidebar-item">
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
            <div class="welcome-banner fade-in">
                <div class="welcome-text">
                    <h2>Hello, <%= loggedInUser.getFullName().split(" ")[0] %></h2>
                    <p>You have <%= sick[2] + casual[2] + earned[2] %> total days of leave remaining for the year 2026.</p>
                </div>
                <div class="welcome-action">
                    <a href="${pageContext.request.contextPath}/apply-leave" class="btn btn-primary">
                        <i data-lucide="plus" style="width: 16px; height: 16px;"></i> Request Leave
                    </a>
                </div>
            </div>
            
            <div class="grid-sidebar-layout">
                <%-- Main Panel --%>
                <div>
                    <%-- Stats Cards Breakdown --%>
                    <div class="balance-grid">
                        <%-- Sick Leave --%>
                        <div class="balance-card sick">
                            <div class="balance-header">
                                <span class="balance-title">Sick Leave</span>
                                <i data-lucide="activity" class="balance-icon" style="width: 18px; height: 18px;"></i>
                            </div>
                            <div class="balance-val"><%= sick[2] %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">days left</span></div>
                            <div class="balance-details">
                                <span>Used: <strong><%= sick[1] %>d</strong></span>
                                <span>Limit: <strong><%= sick[0] %>d</strong></span>
                            </div>
                        </div>
                        
                        <%-- Casual Leave --%>
                        <div class="balance-card casual">
                            <div class="balance-header">
                                <span class="balance-title">Casual Leave</span>
                                <i data-lucide="compass" class="balance-icon" style="width: 18px; height: 18px;"></i>
                            </div>
                            <div class="balance-val"><%= casual[2] %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">days left</span></div>
                            <div class="balance-details">
                                <span>Used: <strong><%= casual[1] %>d</strong></span>
                                <span>Limit: <strong><%= casual[0] %>d</strong></span>
                            </div>
                        </div>
                        
                        <%-- Earned Leave --%>
                        <div class="balance-card earned">
                            <div class="balance-header">
                                <span class="balance-title">Earned Leave</span>
                                <i data-lucide="award" class="balance-icon" style="width: 18px; height: 18px;"></i>
                            </div>
                            <div class="balance-val"><%= earned[2] %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">days left</span></div>
                            <div class="balance-details">
                                <span>Used: <strong><%= earned[1] %>d</strong></span>
                                <span>Limit: <strong><%= earned[0] %>d</strong></span>
                            </div>
                        </div>
                    </div>
                    
                    <%-- Upcoming Leave Strip --%>
                    <div class="panel">
                        <h3 style="font-size: 20px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px;">
                            <i data-lucide="calendar-days" style="color: var(--accent-1); width: 22px; height: 22px;"></i> Upcoming Week
                        </h3>
                        
                        <%-- Date strip --%>
                        <div class="upcoming-strip">
                            <%
                                java.time.LocalDate today = java.time.LocalDate.now();
                                java.time.format.DateTimeFormatter monthFormatter = java.time.format.DateTimeFormatter.ofPattern("MMM");
                                java.time.format.DateTimeFormatter dayNameFormatter = java.time.format.DateTimeFormatter.ofPattern("E");
                                for (int i = 0; i < 7; i++) {
                                    java.time.LocalDate day = today.plusDays(i);
                                    boolean isToday = i == 0;
                            %>
                                <div class="upcoming-date-box <%= isToday ? "active" : "" %>">
                                    <div class="month"><%= day.format(monthFormatter) %></div>
                                    <div class="day"><%= day.getDayOfMonth() %></div>
                                    <div class="day-name"><%= day.format(dayNameFormatter) %></div>
                                </div>
                            <% } %>
                        </div>
                        <p style="font-size: 13px; color: var(--text-secondary);">System displays scheduling availability relative to your local timezone.</p>
                    </div>
                </div>
                
                <%-- Sidebar Widgets --%>
                <div>
                    <%-- Recent Activity --%>
                    <div class="panel" style="padding: 24px;">
                        <h3 style="font-size: 18px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px;">
                            <i data-lucide="history" style="color: var(--accent-2); width: 20px; height: 20px;"></i> Recent Activity
                        </h3>
                        
                        <% if (recentHistory.isEmpty()) { %>
                            <div class="empty-state" style="padding: 24px 12px;">
                                <div class="empty-icon"><i data-lucide="inbox" style="width: 24px; height: 24px;"></i></div>
                                <div class="empty-title" style="font-size: 15px;">No requests found</div>
                                <div class="empty-subtitle" style="font-size: 12px; margin-bottom: 0;">Submit a request to populate.</div>
                            </div>
                        <% } else { %>
                            <div class="timeline">
                                <% for (LeaveRequest req : recentHistory) {
                                    String statusClass = "warning";
                                    if ("APPROVED".equals(req.getStatus())) statusClass = "success";
                                    else if ("REJECTED".equals(req.getStatus())) statusClass = "error";
                                %>
                                    <div class="timeline-item">
                                        <div class="timeline-dot <%= statusClass %>"></div>
                                        <div class="timeline-content">
                                            <div class="timeline-header">
                                                <span style="font-weight: 600; font-size: 13px;"><%= req.getLeaveTypeName() %></span>
                                                <span class="timeline-time" style="font-size: 11px;"><%= dateFormat.format(req.getStartDate()) %></span>
                                            </div>
                                            <div style="font-size: 13px; margin-top: 4px; color: var(--text-secondary);">
                                                Status: <strong class="badge badge-<%= req.getStatus().toLowerCase() %>" style="font-size: 10px; padding: 1px 6px; border: none;"><%= req.getStatus() %></strong>
                                            </div>
                                        </div>
                                    </div>
                                <% } %>
                            </div>
                        <% } %>
                    </div>
                    
                    <%-- Quick Tips --%>
                    <div class="panel" style="padding: 24px;">
                        <h3 style="font-size: 18px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px;">
                            <i data-lucide="help-circle" style="color: var(--highlight); width: 20px; height: 20px;"></i> Guide & Policy
                        </h3>
                        <ul class="tips-list">
                            <li>
                                <i data-lucide="alert-circle" style="width: 16px; height: 16px;"></i>
                                <span>Check with your team members before applying to ensure coverage.</span>
                            </li>
                            <li>
                                <i data-lucide="check-circle" style="width: 16px; height: 16px;"></i>
                                <span>Sick leaves do not roll over to next calendar year.</span>
                            </li>
                            <li>
                                <i data-lucide="info" style="width: 16px; height: 16px;"></i>
                                <span>Emergency off requests can be reviewed instantly by HR admins.</span>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </main>
    </div>
    
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
