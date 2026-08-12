<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lms.model.User" %>
<%@ page import="com.lms.model.LeaveRequest" %>
<%@ page import="com.lms.dao.LeaveRequestDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    User loggedInUser = (User) session.getAttribute("user");
    if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<LeaveRequest> requests = (List<LeaveRequest>) request.getAttribute("leaveRequests");
    
    // Retrieve filter states
    String searchName = (String) request.getAttribute("searchName");
    String statusFilter = (String) request.getAttribute("statusFilter");
    String typeFilter = (String) request.getAttribute("typeFilter");
    String startDate = (String) request.getAttribute("startDate");
    String endDate = (String) request.getAttribute("endDate");
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy");
    SimpleDateFormat dateTimeFormat = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
    
    // Calculate live counts for stats grid & segment chart
    int totalRequests = requests != null ? requests.size() : 0;
    int pendingCount = 0;
    int approvedCount = 0;
    int rejectedCount = 0;
    
    if (requests != null) {
        for (LeaveRequest req : requests) {
            if ("PENDING".equals(req.getStatus())) pendingCount++;
            else if ("APPROVED".equals(req.getStatus())) approvedCount++;
            else if ("REJECTED".equals(req.getStatus())) rejectedCount++;
        }
    }
    
    double approvedPct = totalRequests > 0 ? ((double) approvedCount / totalRequests) * 100 : 0;
    double pendingPct = totalRequests > 0 ? ((double) pendingCount / totalRequests) * 100 : 0;
    double rejectedPct = totalRequests > 0 ? ((double) rejectedCount / totalRequests) * 100 : 0;
    
    // Query department metrics dynamically
    LeaveRequestDAO leaveRequestDAO = new LeaveRequestDAO();
    Map<String, Integer> deptCounts = leaveRequestDAO.getRequestsCountByDepartment();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Leave Management System</title>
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
                    <div class="profile-role">Administrator</div>
                    <div class="profile-dept"><%= loggedInUser.getDepartment() %></div>
                </div>
            </div>
            
            <ul class="sidebar-menu">
                <li class="sidebar-item active">
                    <a href="${pageContext.request.contextPath}/admin/dashboard">
                        <i data-lucide="shield" style="width: 18px; height: 18px;"></i> Dashboard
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
                    <h1>Admin Dashboard</h1>
                    <p>Review leave requests, analyze distribution patterns, and act on submissions.</p>
                </div>
            </div>
            
            <%-- Stat Cards (Metrics Grid - 4 card style consistent with employee) --%>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 20px; margin-bottom: 32px;" class="fade-in">
                <%-- Total Requests --%>
                <div class="balance-card" style="border-top-color: var(--accent-1); border-top-width: 4px;">
                    <div class="balance-header">
                        <span class="balance-title">Total Requests</span>
                        <i data-lucide="inbox" class="balance-icon" style="width: 18px; height: 18px; color: var(--accent-1);"></i>
                    </div>
                    <div class="balance-val"><%= totalRequests %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">received</span></div>
                </div>
                
                <%-- Pending --%>
                <div class="balance-card" style="border-top-color: var(--highlight); border-top-width: 4px;">
                    <div class="balance-header">
                        <span class="balance-title">Pending</span>
                        <i data-lucide="clock" class="balance-icon" style="width: 18px; height: 18px; color: var(--highlight);"></i>
                    </div>
                    <div class="balance-val"><%= pendingCount %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">awaiting</span></div>
                </div>
                
                <%-- Approved --%>
                <div class="balance-card" style="border-top-color: var(--accent-2); border-top-width: 4px;">
                    <div class="balance-header">
                        <span class="balance-title">Approved</span>
                        <i data-lucide="check-circle" class="balance-icon" style="width: 18px; height: 18px; color: var(--accent-2);"></i>
                    </div>
                    <div class="balance-val"><%= approvedCount %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">processed</span></div>
                </div>
                
                <%-- Rejected --%>
                <div class="balance-card" style="border-top-color: var(--error-color); border-top-width: 4px;">
                    <div class="balance-header">
                        <span class="balance-title">Rejected</span>
                        <i data-lucide="x-circle" class="balance-icon" style="width: 18px; height: 18px; color: var(--error-color);"></i>
                    </div>
                    <div class="balance-val"><%= rejectedCount %> <span style="font-size: 14px; font-weight: normal; color: var(--text-secondary);">denied</span></div>
                </div>
            </div>
            
            <div class="grid-sidebar-layout">
                <%-- Main Panel --%>
                <div>
                    <%-- Filters Panel --%>
                    <div class="panel fade-in" style="padding: 24px; margin-bottom: 24px;">
                        <form action="${pageContext.request.contextPath}/admin/dashboard" method="get" class="filter-panel" style="margin-bottom: 0;">
                            <div class="filter-group">
                                <label class="form-label" for="searchName">Employee Name</label>
                                <input type="text" id="searchName" name="searchName" class="form-control" placeholder="Search by name..." value="<%= searchName != null ? searchName : "" %>">
                            </div>
                            
                            <div class="filter-group">
                                <label class="form-label" for="status">Status</label>
                                <select id="status" name="status" class="form-control">
                                    <option value="">All Statuses</option>
                                    <option value="PENDING" <%= "PENDING".equals(statusFilter) ? "selected" : "" %>>Pending</option>
                                    <option value="APPROVED" <%= "APPROVED".equals(statusFilter) ? "selected" : "" %>>Approved</option>
                                    <option value="REJECTED" <%= "REJECTED".equals(statusFilter) ? "selected" : "" %>>Rejected</option>
                                </select>
                            </div>
                            
                            <div class="filter-group">
                                <label class="form-label" for="leaveTypeId">Leave Type</label>
                                <select id="leaveTypeId" name="leaveTypeId" class="form-control">
                                    <option value="">All Types</option>
                                    <option value="1" <%= "1".equals(typeFilter) ? "selected" : "" %>>Sick Leave</option>
                                    <option value="2" <%= "2".equals(typeFilter) ? "selected" : "" %>>Casual Leave</option>
                                    <option value="3" <%= "3".equals(typeFilter) ? "selected" : "" %>>Earned Leave</option>
                                </select>
                            </div>
                            
                            <div class="filter-group">
                                <label class="form-label" for="startDate">From</label>
                                <input type="date" id="startDate" name="startDate" class="form-control" value="<%= startDate != null ? startDate : "" %>">
                            </div>
                            
                            <div class="filter-group">
                                <label class="form-label" for="endDate">To</label>
                                <input type="date" id="endDate" name="endDate" class="form-control" value="<%= endDate != null ? endDate : "" %>">
                            </div>
                            
                            <div style="flex-grow: 0; min-width: 80px;">
                                <button type="submit" class="btn btn-primary" style="height: 46px; padding: 0 20px;">Filter</button>
                            </div>
                        </form>
                    </div>
                    
                    <%-- Requests Table Card --%>
                    <% if (requests == null || requests.isEmpty()) { %>
                        <div class="panel fade-in" style="text-align: center; padding: 60px 24px;">
                            <div class="empty-state">
                                <div class="empty-icon"><i data-lucide="folder-open" style="width: 48px; height: 48px;"></i></div>
                                <div class="empty-title" style="font-size: 20px;">No leave requests found</div>
                                <div class="empty-subtitle">Adjust your filter parameters or search terms to load records.</div>
                            </div>
                        </div>
                    <% } else { %>
                        <div class="panel fade-in" style="padding: 0; overflow: hidden; border-top: 4px solid var(--accent-1);">
                            <div style="padding: 24px 32px; border-bottom: 1px solid var(--border-color);">
                                <h2 style="font-family: var(--font-heading); font-size: 18px; font-weight: 600;">Submissions Log</h2>
                            </div>
                            <div class="table-container" style="margin-top: 0; border: none; border-radius: 0;">
                                <table class="custom-table">
                                    <thead>
                                        <tr>
                                            <th>Employee</th>
                                            <th>Leave Type</th>
                                            <th>From - To</th>
                                            <th>Duration</th>
                                            <th>Reason</th>
                                            <th>Applied On</th>
                                            <th>Status</th>
                                            <th>Reviewed By</th>
                                            <th style="text-align: center;">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (LeaveRequest req : requests) { %>
                                            <tr id="request-row-<%= req.getLeaveId() %>">
                                                <td style="font-weight: 600;"><%= req.getEmployeeName() %></td>
                                                <td style="font-weight: 500;"><%= req.getLeaveTypeName() %></td>
                                                <td>
                                                    <div style="font-size: 13px;"><%= dateFormat.format(req.getStartDate()) %></div>
                                                    <div style="font-size: 11px; color: var(--text-secondary);">to <%= dateFormat.format(req.getEndDate()) %></div>
                                                </td>
                                                <td><%= req.getDurationDays() %> <%= req.getDurationDays() == 1 ? "day" : "days" %></td>
                                                <td style="max-width: 140px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;" title="<%= req.getReason() %>">
                                                    <%= req.getReason() %>
                                                </td>
                                                <td style="font-size: 12px; color: var(--text-secondary);">
                                                    <%= dateTimeFormat.format(req.getAppliedOn()) %>
                                                </td>
                                                <td class="status-cell">
                                                    <% if ("PENDING".equals(req.getStatus())) { %>
                                                        <span class="badge badge-pending">Pending</span>
                                                    <% } else if ("APPROVED".equals(req.getStatus())) { %>
                                                        <span class="badge badge-approved">Approved</span>
                                                    <% } else if ("REJECTED".equals(req.getStatus())) { %>
                                                        <span class="badge badge-rejected">Rejected</span>
                                                    <% } %>
                                                </td>
                                                <td class="reviewed-cell">
                                                    <% if (req.getReviewerName() != null) { %>
                                                        <div style="font-size: 13px; font-weight: 500;"><%= req.getReviewerName() %></div>
                                                        <div style="font-size: 11px; color: var(--text-secondary);">
                                                            <%= dateTimeFormat.format(req.getReviewedOn()) %>
                                                        </div>
                                                    <% } else { %>
                                                        <span style="color: var(--text-secondary); font-size: 13px;">—</span>
                                                    <% } %>
                                                </td>
                                                <td class="actions-cell" style="text-align: center;">
                                                    <% if ("PENDING".equals(req.getStatus())) { %>
                                                        <div class="action-buttons" style="justify-content: center;">
                                                            <button class="btn-icon btn-icon-approve btn-admin-action" data-id="<%= req.getLeaveId() %>" data-action="approve" title="Approve">
                                                                <i data-lucide="check" style="width: 15px; height: 15px;"></i>
                                                            </button>
                                                            <button class="btn-icon btn-icon-reject btn-admin-action" data-id="<%= req.getLeaveId() %>" data-action="reject" title="Reject">
                                                                <i data-lucide="x" style="width: 15px; height: 15px;"></i>
                                                            </button>
                                                        </div>
                                                    <% } else { %>
                                                        <span style="color: var(--text-secondary); font-size: 13px;">No actions</span>
                                                    <% } %>
                                                </td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    <% } %>
                </div>
                
                <%-- Sidebar Widgets --%>
                <div>
                    <%-- Distribution Chart --%>
                    <div class="panel" style="padding: 24px; margin-bottom: 24px;">
                        <h3 style="font-size: 18px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px; font-family: var(--font-heading); font-weight: 600;">
                            <i data-lucide="pie-chart" style="color: var(--accent-1); width: 20px; height: 20px;"></i> Status Share
                        </h3>
                        
                        <div class="bar-chart-widget">
                            <% if (totalRequests == 0) { %>
                                <p style="font-size: 13px; text-align: center; color: var(--text-secondary);">No data available</p>
                            <% } else { %>
                                <div class="chart-bar-container" style="height: 20px; border-radius: var(--radius-sm);">
                                    <div class="chart-segment segment-approved" style="width: <%= approvedPct %>%; background-color: var(--success-color);" title="Approved: <%= approvedCount %>"></div>
                                    <div class="chart-segment segment-pending" style="width: <%= pendingPct %>%; background-color: var(--warning-color);" title="Pending: <%= pendingCount %>"></div>
                                    <div class="chart-segment segment-rejected" style="width: <%= rejectedPct %>%; background-color: var(--error-color);" title="Rejected: <%= rejectedCount %>"></div>
                                </div>
                                <div class="chart-legend" style="margin-top: 16px; display: flex; flex-direction: column; gap: 8px;">
                                    <div class="legend-item" style="display: flex; align-items: center; gap: 8px; font-size: 13px;">
                                        <div class="legend-color segment-approved" style="width: 12px; height: 12px; border-radius: 3px; background-color: var(--success-color);"></div>
                                        <span>Approved (<%= approvedCount %>)</span>
                                    </div>
                                    <div class="legend-item" style="display: flex; align-items: center; gap: 8px; font-size: 13px;">
                                        <div class="legend-color segment-pending" style="width: 12px; height: 12px; border-radius: 3px; background-color: var(--warning-color);"></div>
                                        <span>Pending (<%= pendingCount %>)</span>
                                    </div>
                                    <div class="legend-item" style="display: flex; align-items: center; gap: 8px; font-size: 13px;">
                                        <div class="legend-color segment-rejected" style="width: 12px; height: 12px; border-radius: 3px; background-color: var(--error-color);"></div>
                                        <span>Rejected (<%= rejectedCount %>)</span>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    </div>
                    
                    <%-- Department Breakdown Panel --%>
                    <div class="panel" style="padding: 24px; margin-bottom: 24px;">
                        <h3 style="font-size: 18px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px; font-family: var(--font-heading); font-weight: 600;">
                            <i data-lucide="bar-chart-2" style="color: var(--accent-2); width: 20px; height: 20px;"></i> Department Breakdown
                        </h3>
                        
                        <div class="dept-list">
                            <%
                                int maxCount = 1;
                                for (int count : deptCounts.values()) {
                                    if (count > maxCount) maxCount = count;
                                }
                                for (Map.Entry<String, Integer> entry : deptCounts.entrySet()) {
                                    double widthPct = ((double) entry.getValue() / maxCount) * 100;
                            %>
                                    <div class="dept-item" style="margin-bottom: 12px; display: flex; align-items: center; justify-content: space-between; font-size: 13px;">
                                        <span class="dept-name" style="width: 100px; font-weight: 500; overflow: hidden; text-overflow: ellipsis; white-space: nowrap;"><%= entry.getKey() %></span>
                                        <div class="dept-bar-wrapper" style="flex-grow: 1; margin: 0 12px; height: 8px; background-color: var(--bg-color); border-radius: 4px; overflow: hidden; border: 1px solid var(--border-color);">
                                            <div class="dept-bar" style="height: 100%; background-color: var(--accent-2); width: <%= widthPct %>%;"></div>
                                        </div>
                                        <span class="dept-count" style="font-weight: 600; text-align: right;"><%= entry.getValue() %></span>
                                    </div>
                            <% } %>
                        </div>
                    </div>
                    
                    <%-- Recent Activity Panel (latest 5 actions) --%>
                    <div class="panel" style="padding: 24px;">
                        <h3 style="font-size: 18px; margin-bottom: 16px; display: flex; align-items: center; gap: 8px; font-family: var(--font-heading); font-weight: 600;">
                            <i data-lucide="bell" style="color: var(--highlight); width: 20px; height: 20px;"></i> Recent Activity
                        </h3>
                        
                        <div class="timeline" style="padding-left: 20px;">
                            <%
                                int timelineCount = 0;
                                if (requests != null) {
                                    for (LeaveRequest req : requests) {
                                        if (!"PENDING".equals(req.getStatus())) {
                                            timelineCount++;
                                            String statusClass = "success";
                                            String actionLabel = "approved";
                                            if ("REJECTED".equals(req.getStatus())) {
                                                statusClass = "error";
                                                actionLabel = "rejected";
                                            }
                            %>
                                            <div class="timeline-item" style="margin-bottom: 16px;">
                                                <div class="timeline-dot <%= statusClass %>" style="left: -20px; width: 11px; height: 11px; top: 6px;"></div>
                                                <div class="timeline-content" style="padding: 8px 12px; background-color: var(--bg-color);">
                                                    <div style="font-size: 11px; color: var(--text-secondary);">
                                                        <%= dateTimeFormat.format(req.getReviewedOn()) %>
                                                    </div>
                                                    <div style="font-size: 13px; font-weight: 500; margin-top: 4px;">
                                                        <strong><%= req.getEmployeeName() %></strong>: <%= actionLabel %>
                                                    </div>
                                                </div>
                                            </div>
                            <%
                                            if (timelineCount >= 5) break;
                                        }
                                    }
                                }
                                if (timelineCount == 0) {
                            %>
                                    <div style="font-size: 13px; color: var(--text-secondary); text-align: center; padding: 12px 0;">No action log available.</div>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
    
    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
