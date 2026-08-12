// Main client-side scripts for Employee Leave Management System

document.addEventListener("DOMContentLoaded", () => {
    // Setup event listeners for forms and dynamic actions
    setupLeaveFormValidation();
    setupAdminActions();
});

/**
 * Validates the Apply Leave Form.
 * Ensures no past dates are selected and end date is >= start date.
 */
function setupLeaveFormValidation() {
    const leaveForm = document.getElementById("applyLeaveForm");
    if (!leaveForm) return;

    const startDateInput = document.getElementById("startDate");
    const endDateInput = document.getElementById("endDate");
    const errorDiv = document.getElementById("clientErrorMsg");

    // Set minimum date to today for start date
    const today = new Date().toISOString().split("T")[0];
    startDateInput.setAttribute("min", today);
    endDateInput.setAttribute("min", today);

    startDateInput.addEventListener("change", () => {
        // Automatically set min of end date to start date selection
        endDateInput.setAttribute("min", startDateInput.value);
    });

    leaveForm.addEventListener("submit", (e) => {
        errorDiv.style.display = "none";
        errorDiv.innerText = "";

        const startVal = startDateInput.value;
        const endVal = endDateInput.value;

        if (!startVal || !endVal) {
            e.preventDefault();
            showClientError("Please select both start and end dates.");
            return;
        }

        const start = new Date(startVal);
        const end = new Date(endVal);
        const todayDate = new Date(today);

        // Normalize times for accurate date calculations
        start.setHours(0,0,0,0);
        end.setHours(0,0,0,0);
        todayDate.setHours(0,0,0,0);

        if (start < todayDate) {
            e.preventDefault();
            showClientError("Start date cannot be in the past.");
            return;
        }

        if (end < start) {
            e.preventDefault();
            showClientError("End date must be on or after the start date.");
            return;
        }
    });

    function showClientError(msg) {
        errorDiv.innerText = msg;
        errorDiv.style.display = "flex";
        errorDiv.scrollIntoView({ behavior: "smooth", block: "center" });
    }
}

/**
 * Sets up AJAX event listeners for approving/rejecting leave requests.
 */
function setupAdminActions() {
    const actionButtons = document.querySelectorAll(".btn-admin-action");
    if (actionButtons.length === 0) return;

    actionButtons.forEach(btn => {
        btn.addEventListener("click", (e) => {
            e.preventDefault();
            const leaveId = btn.getAttribute("data-id");
            const action = btn.getAttribute("data-action"); // "approve" or "reject"
            const row = document.getElementById(`request-row-${leaveId}`);

            if (!leaveId || !action) return;

            // Confirm dialog
            const confirmMsg = `Are you sure you want to ${action} this leave request?`;
            if (!confirm(confirmMsg)) return;

            // Send AJAX request
            performStatusUpdate(leaveId, action, row);
        });
    });
}

/**
 * Performs status update call via fetch API and updates UI.
 */
function performStatusUpdate(leaveId, action, row) {
    const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf("/admin/"));
    const url = `${contextPath}/admin/action`;

    const params = new URLSearchParams();
    params.append("leaveId", leaveId);
    params.append("action", action);
    params.append("ajax", "true");

    fetch(url, {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: params
    })
    .then(response => {
        if (!response.ok) {
            throw new Error("Network response was not ok");
        }
        return response.json();
    })
    .then(data => {
        if (data.status === "success") {
            // Update row status cell and actions cell dynamically
            updateRowUI(row, action);
            showToast(data.message, "success");
        } else {
            showToast(data.message || "Operation failed.", "danger");
        }
    })
    .catch(error => {
        console.error("Error updating status:", error);
        showToast("An error occurred. Reloading page...", "danger");
        setTimeout(() => window.location.reload(), 1500);
    });
}

/**
 * Updates the row elements (Status and actions) dynamically.
 */
function updateRowUI(row, action) {
    const statusCell = row.querySelector(".status-cell");
    const actionsCell = row.querySelector(".actions-cell");
    const reviewedCell = row.querySelector(".reviewed-cell");

    if (action === "approve") {
        statusCell.innerHTML = `<span class="badge badge-approved">Approved</span>`;
    } else {
        statusCell.innerHTML = `<span class="badge badge-rejected">Rejected</span>`;
    }

    // Clear actions
    actionsCell.innerHTML = `<span style="color: var(--text-secondary); font-size: 13px;">No actions</span>`;

    // Update reviewed metadata
    if (reviewedCell) {
        const todayStr = new Date().toLocaleDateString("en-IN", {
            day: "2-digit",
            month: "short",
            year: "numeric"
        });
        reviewedCell.innerHTML = `<div style="font-size: 13px; color: var(--text-primary);">System Admin</div>
                                  <div style="font-size: 11px; color: var(--text-secondary);">${todayStr}</div>`;
    }
}

/**
 * Triggers a premium snackbar/toast alert message.
 */
function showToast(message, type = "success") {
    // Check if toast container exists, if not create it
    let container = document.getElementById("toast-container");
    if (!container) {
        container = document.createElement("div");
        container.id = "toast-container";
        container.style.position = "fixed";
        container.style.bottom = "20px";
        container.style.right = "20px";
        container.style.zIndex = "9999";
        container.style.display = "flex";
        container.style.flexDirection = "column";
        container.style.gap = "10px";
        document.body.appendChild(container);
    }

    const toast = document.createElement("div");
    toast.className = `glass-panel alert alert-${type}`;
    toast.style.margin = "0";
    toast.style.minWidth = "250px";
    toast.style.boxShadow = "0 10px 15px -3px rgba(0, 0, 0, 0.5)";
    toast.style.animation = "slideIn 0.3s cubic-bezier(0.4, 0, 0.2, 1) forwards";
    toast.style.padding = "14px 20px";
    toast.style.borderRadius = "8px";
    toast.style.fontSize = "14px";
    toast.style.display = "flex";
    toast.style.alignItems = "center";
    toast.style.gap = "10px";

    // Set transition styles in script
    const styleSheet = document.createElement("style");
    styleSheet.innerText = `
        @keyframes slideIn {
            from { transform: translateX(120%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        @keyframes fadeOut {
            from { opacity: 1; transform: scale(1); }
            to { opacity: 0; transform: scale(0.9); }
        }
    `;
    document.head.appendChild(styleSheet);

    const icon = type === "success" ? "✓" : "⚠";
    toast.innerHTML = `<span style="font-weight: bold; font-size: 16px;">${icon}</span> <span>${message}</span>`;
    container.appendChild(toast);

    // Auto-remove toast after 4 seconds
    setTimeout(() => {
        toast.style.animation = "fadeOut 0.4s ease forwards";
        setTimeout(() => toast.remove(), 400);
    }, 4000);
}
