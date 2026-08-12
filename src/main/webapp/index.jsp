<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Leave Management System</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=3">
</head>
<body>
    <%-- Header / Navbar --%>
    <header class="landing-header">
        <div class="container landing-nav">
            <div class="logo-serif">LMS Portal</div>
            <div style="display: flex; gap: 16px; align-items: center;">
                <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-secondary" style="padding: 8px 16px; font-size: 14px;">Sign In</a>
                <a href="${pageContext.request.contextPath}/register.jsp" class="btn btn-primary" style="padding: 8px 16px; font-size: 14px;">Get Started</a>
            </div>
        </div>
    </header>

    <%-- Hero Section --%>
    <section class="hero">
        <div class="container fade-in">
            <span class="eyebrow" style="color: var(--accent-2);">Workforce Management</span>
            <h1 style="font-family: var(--font-heading); color: var(--text-primary);">Modern Leave Management, Simplified.</h1>
            <p>Empower your team with intuitive self-service requests, real-time balance tracking, and seamless single-click manager approvals.</p>
            <div class="hero-actions">
                <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary">Launch Portal</a>
                <a href="#features" class="btn btn-secondary">Explore Features</a>
            </div>
        </div>
    </section>

    <%-- How It Works --%>
    <section class="steps-section" style="background-color: var(--bg-color); border-top: 1px solid var(--border-color); border-bottom: 1px solid var(--border-color); padding: 80px 0;">
        <div class="container">
            <div class="section-title-center">
                <span class="eyebrow" style="color: var(--accent-2);">Workflow</span>
                <h2>Three Steps to Time-Off Clarity</h2>
                <p>Designed to save time for both employees and human resource managers.</p>
            </div>
            
            <div class="steps-grid">
                <div class="step-card card" style="border-top: 4px solid var(--accent-1); text-align: left; padding: 32px 24px;">
                    <div class="step-num" style="margin: 0 0 20px 0;">1</div>
                    <h3>Request Leave</h3>
                    <p>Select leave type, pick calendar dates, and submit a brief description. All validations run instantly.</p>
                </div>
                
                <div class="step-card card" style="border-top: 4px solid var(--accent-2); text-align: left; padding: 32px 24px;">
                    <div class="step-num" style="margin: 0 0 20px 0;">2</div>
                    <h3>Automated Validation</h3>
                    <p>The system automatically checks constraints, verifies remaining balances, and puts the request in Pending status.</p>
                </div>
                
                <div class="step-card card" style="border-top: 4px solid var(--highlight); text-align: left; padding: 32px 24px;">
                    <div class="step-num" style="margin: 0 0 20px 0;">3</div>
                    <h3>Single-Click Action</h3>
                    <p>Administrators search and review entries, then approve or reject instantly via secure AJAX updates.</p>
                </div>
            </div>
        </div>
    </section>

    <%-- Features Grid --%>
    <section class="features-section" id="features" style="background-color: var(--bg-color); padding: 80px 0;">
        <div class="container">
            <div class="section-title-center">
                <span class="eyebrow" style="color: var(--accent-2);">System Capabilities</span>
                <h2>Features Built for Modern Teams</h2>
                <p>Enjoy a considered internal HR tool that feels responsive, reliable, and secure.</p>
            </div>

            <div class="features-grid">
                <div class="feature-item" style="border-top: 4px solid var(--accent-1);">
                    <div class="feature-icon-wrapper">
                        <i data-lucide="user-check" style="width: 28px; height: 28px; color: var(--accent-1);"></i>
                    </div>
                    <h3>Self-Service Profile</h3>
                    <p>Employees register, check stats, request time off, and access logs through a centralized secure hub.</p>
                </div>

                <div class="feature-item" style="border-top: 4px solid var(--accent-2);">
                    <div class="feature-icon-wrapper">
                        <i data-lucide="calculator" style="width: 28px; height: 28px; color: var(--accent-2);"></i>
                    </div>
                    <h3>Live Balance Tracking</h3>
                    <p>Calculates exact remaining metrics for Sick, Casual, and Earned leaves, adjusting instantly upon approval.</p>
                </div>

                <div class="feature-item" style="border-top: 4px solid var(--highlight);">
                    <div class="feature-icon-wrapper">
                        <i data-lucide="shield-check" style="width: 28px; height: 28px; color: var(--highlight);"></i>
                    </div>
                    <h3>Hashed BCrypt Security</h3>
                    <p>Keeps accounts safe. Passwords undergo irreversible salt hashing before entering MySQL storage.</p>
                </div>

                <div class="feature-item" style="border-top: 4px solid var(--accent-1);">
                    <div class="feature-icon-wrapper">
                        <i data-lucide="sliders" style="width: 28px; height: 28px; color: var(--accent-1);"></i>
                    </div>
                    <h3>Dynamic Filter System</h3>
                    <p>Administrators search employee names and filter requests by status, leave types, and date ranges.</p>
                </div>

                <div class="feature-item" style="border-top: 4px solid var(--accent-2);">
                    <div class="feature-icon-wrapper">
                        <i data-lucide="zap" style="width: 28px; height: 28px; color: var(--accent-2);"></i>
                    </div>
                    <h3>Instant AJAX Updates</h3>
                    <p>Accept or deny leave requests from the list without page reloads. History changes reflect immediately.</p>
                </div>

                <div class="feature-item" style="border-top: 4px solid var(--highlight);">
                    <div class="feature-icon-wrapper">
                        <i data-lucide="calendar" style="width: 28px; height: 28px; color: var(--highlight);"></i>
                    </div>
                    <h3>Pre-Validated Limits</h3>
                    <p>Includes built-in validation rules ensuring start/end dates are ordered and block past date submissions.</p>
                </div>
            </div>
        </div>
    </section>

    <%-- Stats / Trust Section --%>
    <section class="trust-section" style="background-color: var(--surface-color); border-top: 1px solid var(--border-color); border-bottom: 1px solid var(--border-color); padding: 80px 0;">
        <div class="container">
            <span class="eyebrow" style="color: var(--accent-2);">Milestones</span>
            <h2 style="font-size: 32px; margin-bottom: 8px;">Time-Off Analytics at a Glance</h2>
            <p>Our Leave Management Portal is optimized for high availability, zero paper waste, and rapid processing.</p>
            
            <div class="trust-grid">
                <div class="trust-stat card" style="border-top: 4px solid var(--accent-1);">
                    <h4 style="color: var(--accent-1); font-family: var(--font-heading); font-size: 36px; font-weight: 700; margin-bottom: 8px;">24/7</h4>
                    <p>Self-Service Access</p>
                </div>
                <div class="trust-stat card" style="border-top: 4px solid var(--accent-2);">
                    <h4 style="color: var(--accent-2); font-family: var(--font-heading); font-size: 36px; font-weight: 700; margin-bottom: 8px;">100%</h4>
                    <p>Secure DB Transactions</p>
                </div>
                <div class="trust-stat card" style="border-top: 4px solid var(--highlight);">
                    <h4 style="color: var(--highlight); font-family: var(--font-heading); font-size: 36px; font-weight: 700; margin-bottom: 8px;">0</h4>
                    <p>Paper Form Submissions</p>
                </div>
                <div class="trust-stat card" style="border-top: 4px solid var(--accent-1);">
                    <h4 style="color: var(--accent-1); font-family: var(--font-heading); font-size: 36px; font-weight: 700; margin-bottom: 8px;">1 Sec</h4>
                    <p>AJAX Approval Time</p>
                </div>
            </div>
        </div>
    </section>

    <%-- Footer --%>
    <footer class="landing-footer" style="background-color: var(--bg-color); border-top: none;">
        <div class="container">
            <p style="font-size: 14px; color: var(--text-secondary);">&copy; 2026 Leave Management System Portal. Designed with a considered editorial identity.</p>
        </div>
    </footer>

    <script src="https://unpkg.com/lucide@latest"></script>
    <script>
        lucide.createIcons();
    </script>
</body>
</html>
