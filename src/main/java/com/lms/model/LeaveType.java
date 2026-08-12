package com.lms.model;

public class LeaveType {
    private int leaveTypeId;
    private String typeName;
    private int maxDaysPerYear;

    public LeaveType() {}

    public LeaveType(int leaveTypeId, String typeName, int maxDaysPerYear) {
        this.leaveTypeId = leaveTypeId;
        this.typeName = typeName;
        this.maxDaysPerYear = maxDaysPerYear;
    }

    public int getLeaveTypeId() {
        return leaveTypeId;
    }

    public void setLeaveTypeId(int leaveTypeId) {
        this.leaveTypeId = leaveTypeId;
    }

    public String getTypeName() {
        return typeName;
    }

    public void setTypeName(String typeName) {
        this.typeName = typeName;
    }

    public int getMaxDaysPerYear() {
        return maxDaysPerYear;
    }

    public void setMaxDaysPerYear(int maxDaysPerYear) {
        this.maxDaysPerYear = maxDaysPerYear;
    }

    @Override
    public String toString() {
        return "LeaveType{" +
                "leaveTypeId=" + leaveTypeId +
                ", typeName='" + typeName + '\'' +
                ", maxDaysPerYear=" + maxDaysPerYear +
                '}';
    }
}
