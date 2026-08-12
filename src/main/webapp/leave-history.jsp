<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lms.model.User" %>
<%@ page import="com.lms.model.LeaveRequest" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<LeaveRequest> history = (List<LeaveRequest>) request.getAttribute("leaveHistory");
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy");
    SimpleDateFormat dateTimeFormat = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
    
    // Calculate summary statistics dynamically
    int totalReqs = history != null ? history.size() : 0;
    int totalApproved = 0;
    int totalDaysUsed = 0;
    if (history != null) {
        for (LeaveRequest req : history) {
            if ("APPROVED".equals(req.getStatus())) {
                totalApproved++;
                totalDaysUsed += req.getDurationDays();
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leave History - Leave Management System</title>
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
                <li class="sidebar-item">
                    <a href="${pageContext.request.contextPath}/apply-leave">
                        <i data-lucide="edit-3" style="width: 18px; height: 18px;"></i> Apply for Leave
                    </a>
                </li>
                <li class="sidebar-item active">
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
                    <h1>My Leave History</h1>
                    <p>Track your submitted requests and their review statuses.</p>
                </div>
            </div>
            
            <%-- Top Statistics Strip --%>
            <div class="balance-grid fade-in" style="margin-bottom: 32px;">
                <%-- Total Requests --%>
                <div class="balance-card sick" style="border-top-color: var(--accent-1);">
                    <div class="balance-header">
                        <span class="balance-title">Total Requests</span>
                        <i data-lucide="folder-open" class="balance-icon" style="width: 18px; height: 18px; color: var(--accent-1);"></i>
                    </div>
                    <div class="balance-val"><%= totalReqs %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">submitted</span></div>
                </div>
                
                <%-- Approved Requests --%>
                <div class="balance-card casual" style="border-top-color: var(--accent-2);">
                    <div class="balance-header">
                        <span class="balance-title">Approved Requests</span>
                        <i data-lucide="check-circle" class="balance-icon" style="width: 18px; height: 18px; color: var(--accent-2);"></i>
                    </div>
                    <div class="balance-val"><%= totalApproved %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">approved</span></div>
                </div>
                
                <%-- Total Days Used --%>
                <div class="balance-card earned" style="border-top-color: var(--highlight);">
                    <div class="balance-header">
                        <span class="balance-title">Approved Time Off</span>
                        <i data-lucide="calendar" class="balance-icon" style="width: 18px; height: 18px; color: var(--highlight);"></i>
                    </div>
                    <div class="balance-val"><%= totalDaysUsed %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">days used</span></div>
                </div>
            </div>
            
            <% if (history == null || history.isEmpty()) { %>
                <div class="panel fade-in" style="text-align: center; padding: 60px 24px;">
                    <div class="empty-state">
                        <div class="empty-icon"><i data-lucide="calendar-x" style="width: 48px; height: 48px;"></i></div>
                        <div class="empty-title" style="font-size: 20px;">No time-off requests yet</div>
                        <div class="empty-subtitle">You have not submitted any leave requests for the year 2026.</div>
                        <a href="${pageContext.request.contextPath}/apply-leave" class="btn btn-primary">
                            <i data-lucide="plus" style="width: 16px; height: 16px;"></i> Request Leave
                        </a>
                    </div>
                </div>
            <% } else { %>
                <div class="panel fade-in" style="padding: 0; overflow: hidden; border-top: 4px solid var(--accent-1);">
                    <div style="padding: 24px 32px; border-bottom: 1px solid var(--border-color);">
                        <h2 style="font-family: var(--font-heading); font-size: 18px; font-weight: 600;">Request History</h2>
                    </div>
                    <div class="table-container" style="margin-top: 0; border: none; border-radius: 0;">
                        <table class="custom-table">
                            <thead>
                                <tr>
                                    <th>Leave Type</th>
                                    <th>From Date</th>
                                    <th>To Date</th>
                                    <th>Duration</th>
                                    <th>Reason</th>
                                    <th>Applied On</th>
                                    <th>Status</th>
                                    <th>Reviewed By</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (LeaveRequest req : history) { %>
                                    <tr>
                                        <td style="font-weight: 600;"><%= req.getLeaveTypeName() %></td>
                                        <td><%= dateFormat.format(req.getStartDate()) %></td>
                                        <td><%= dateFormat.format(req.getEndDate()) %></td>
                                        <td><%= req.getDurationDays() %> <%= req.getDurationDays() == 1 ? "day" : "days" %></td>
                                        <td style="max-width: 220px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;" title="<%= req.getReason() %>">
                                            <%= req.getReason() %>
                                        </td>
                                        <td style="font-size: 13px; color: var(--text-secondary);">
                                            <%= dateTimeFormat.format(req.getAppliedOn()) %>
                                        </td>
                                        <td>
                                            <% if ("PENDING".equals(req.getStatus())) { %>
                                                <span class="badge badge-pending">Pending</span>
                                            <% } else if ("APPROVED".equals(req.getStatus())) { %>
                                                <span class="badge badge-approved">Approved</span>
                                            <% } else if ("REJECTED".equals(req.getStatus())) { %>
                                                <span class="badge badge-rejected">Rejected</span>
                                            <% } %>
                                        </td>
                                        <td>
                                            <% if (req.getReviewerName() != null) { %>
                                                <div style="font-weight: 500;"><%= req.getReviewerName() %></div>
                                                <div style="font-size: 11px; color: var(--text-secondary);">
                                                    <%= dateTimeFormat.format(req.getReviewedOn()) %>
                                                </div>
                                            <% } else { %>
                                                <span style="color: var(--text-secondary); font-size: 13px;">—</span>
                                            <% } %>
                                        </td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            <% } %>
        </main>
    </div>
    
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
