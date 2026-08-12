package com.lms.dao;

import com.lms.model.LeaveRequest;
import com.lms.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class LeaveRequestDAO {

    /**
     * Inserts a new leave request.
     * @param request LeaveRequest details
     * @return true if successful
     */
    public boolean applyLeave(LeaveRequest request) {
        String sql = "INSERT INTO leave_requests (user_id, leave_type_id, start_date, end_date, reason, status) VALUES (?, ?, ?, ?, ?, 'PENDING')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, request.getUserId());
            ps.setInt(2, request.getLeaveTypeId());
            ps.setDate(3, request.getStartDate());
            ps.setDate(4, request.getEndDate());
            ps.setString(5, request.getReason());
            
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Fetches leave requests for a specific employee.
     * @param userId user ID of employee
     * @return List of LeaveRequests
     */
    public List<LeaveRequest> getLeaveHistoryByUserId(int userId) {
        List<LeaveRequest> history = new ArrayList<>();
        String sql = "SELECT lr.*, lt.type_name, u.full_name as reviewer_name " +
                     "FROM leave_requests lr " +
                     "JOIN leave_types lt ON lr.leave_type_id = lt.leave_type_id " +
                     "LEFT JOIN users u ON lr.reviewed_by = u.user_id " +
                     "WHERE lr.user_id = ? " +
                     "ORDER BY lr.applied_on DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LeaveRequest req = extractLeaveRequest(rs);
                    req.setLeaveTypeName(rs.getString("type_name"));
                    req.setReviewerName(rs.getString("reviewer_name"));
                    history.add(req);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return history;
    }

    /**
     * Updates status of a leave request (Approve/Reject).
     * @param leaveId request ID
     * @param status APPROVED or REJECTED
     * @param reviewedBy admin user ID
     * @return true if successful
     */
    public boolean updateLeaveStatus(int leaveId, String status, int reviewedBy) {
        String sql = "UPDATE leave_requests SET status = ?, reviewed_by = ?, reviewed_on = NOW() WHERE leave_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, status);
            ps.setInt(2, reviewedBy);
            ps.setInt(3, leaveId);
            
            int rows = ps.executeUpdate();
            return rows > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Gets summary statistics for an employee's dashboard:
     * - Key is Leave Type Name (e.g. "Sick Leave")
     * - Value is integer array [maxDays, daysTaken, remainingDays]
     * @param userId user ID
     * @return Map of leave balances
     */
    public Map<String, int[]> getLeaveBalances(int userId) {
        Map<String, int[]> balances = new HashMap<>();
        String sql = "SELECT lt.type_name, lt.max_days_per_year, " +
                     "COALESCE(SUM(CASE WHEN lr.status = 'APPROVED' AND YEAR(lr.start_date) = YEAR(CURDATE()) " +
                     "THEN (DATEDIFF(lr.end_date, lr.start_date) + 1) ELSE 0 END), 0) as days_taken " +
                     "FROM leave_types lt " +
                     "LEFT JOIN leave_requests lr ON lt.leave_type_id = lr.leave_type_id AND lr.user_id = ? " +
                     "GROUP BY lt.leave_type_id, lt.type_name, lt.max_days_per_year";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String typeName = rs.getString("type_name");
                    int maxDays = rs.getInt("max_days_per_year");
                    int daysTaken = rs.getInt("days_taken");
                    int remaining = Math.max(0, maxDays - daysTaken);
                    balances.put(typeName, new int[]{maxDays, daysTaken, remaining});
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return balances;
    }

    /**
     * Gets all leave requests with filters (Admin search).
     * Builds SQL query dynamically.
     */
    public List<LeaveRequest> getAllLeaveRequests(String searchName, String statusFilter, String typeFilter, String startDateStr, String endDateStr) {
        List<LeaveRequest> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT lr.*, lt.type_name, u.full_name as employee_name, rev.full_name as reviewer_name " +
            "FROM leave_requests lr " +
            "JOIN users u ON lr.user_id = u.user_id " +
            "JOIN leave_types lt ON lr.leave_type_id = lt.leave_type_id " +
            "LEFT JOIN users rev ON lr.reviewed_by = rev.user_id " +
            "WHERE 1=1 "
        );

        List<Object> params = new ArrayList<>();

        if (searchName != null && !searchName.trim().isEmpty()) {
            sql.append("AND u.full_name LIKE ? ");
            params.add("%" + searchName.trim() + "%");
        }

        if (statusFilter != null && !statusFilter.trim().isEmpty()) {
            sql.append("AND lr.status = ? ");
            params.add(statusFilter.trim());
        }

        if (typeFilter != null && !typeFilter.trim().isEmpty()) {
            try {
                int typeId = Integer.parseInt(typeFilter.trim());
                sql.append("AND lr.leave_type_id = ? ");
                params.add(typeId);
            } catch (NumberFormatException ignored) {}
        }

        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            sql.append("AND lr.start_date >= ? ");
            params.add(Date.valueOf(startDateStr.trim()));
        }

        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            sql.append("AND lr.end_date <= ? ");
            params.add(Date.valueOf(endDateStr.trim()));
        }

        sql.append("ORDER BY lr.applied_on DESC");

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            
            for (int i = 0; i < params.size(); i++) {
                Object p = params.get(i);
                if (p instanceof String) {
                    ps.setString(i + 1, (String) p);
                } else if (p instanceof Integer) {
                    ps.setInt(i + 1, (Integer) p);
                } else if (p instanceof Date) {
                    ps.setDate(i + 1, (Date) p);
                }
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LeaveRequest req = extractLeaveRequest(rs);
                    req.setEmployeeName(rs.getString("employee_name"));
                    req.setLeaveTypeName(rs.getString("type_name"));
                    req.setReviewerName(rs.getString("reviewer_name"));
                    list.add(req);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Helper to map result set to model
    private LeaveRequest extractLeaveRequest(ResultSet rs) throws SQLException {
        LeaveRequest req = new LeaveRequest();
        req.setLeaveId(rs.getInt("leave_id"));
        req.setUserId(rs.getInt("user_id"));
        req.setLeaveTypeId(rs.getInt("leave_type_id"));
        req.setStartDate(rs.getDate("start_date"));
        req.setEndDate(rs.getDate("end_date"));
        req.setReason(rs.getString("reason"));
        req.setStatus(rs.getString("status"));
        req.setAppliedOn(rs.getTimestamp("applied_on"));
        
        int revId = rs.getInt("reviewed_by");
        if (rs.wasNull()) {
            req.setReviewedBy(null);
        } else {
            req.setReviewedBy(revId);
        }
        
        req.setReviewedOn(rs.getTimestamp("reviewed_on"));
        return req;
    }

    /**
     * Gets count of leave requests grouped by department.
     */
    public Map<String, Integer> getRequestsCountByDepartment() {
        Map<String, Integer> map = new java.util.LinkedHashMap<>();
        String sql = "SELECT u.department, COUNT(lr.leave_id) as count " +
                     "FROM users u " +
                     "LEFT JOIN leave_requests lr ON u.user_id = lr.user_id " +
                     "WHERE u.role = 'EMPLOYEE' " +
                     "GROUP BY u.department " +
                     "ORDER BY count DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String dept = rs.getString("department");
                if (dept != null) {
                    map.put(dept, rs.getInt("count"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return map;
    }
}
