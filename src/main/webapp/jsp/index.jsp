<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Employee Portal | Dashboard</title>

<style>
:root {
    --primary: #4f46e5;
    --primary-dark: #3730a3;
    --background: #f1f5f9;
    --surface: #ffffff;
    --text: #0f172a;
    --muted: #64748b;
    --border: #e2e8f0;

    --blue: #2563eb;
    --blue-bg: #eff6ff;
    --amber: #d97706;
    --amber-bg: #fffbeb;
    --emerald: #059669;
    --emerald-bg: #ecfdf5;
    --rose: #e11d48;
    --rose-bg: #fff1f2;
    --violet: #7c3aed;
    --violet-bg: #f5f3ff;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
}

body {
    min-height: 100vh;
    background: var(--background);
    background-image: radial-gradient(#cbd5e1 1px, transparent 1px);
    background-size: 24px 24px;
    color: var(--text);
}

/* Navbar */
.navbar {
    height: 75px;
    background: rgba(255, 255, 255, 0.9);
    backdrop-filter: blur(10px);
    border-bottom: 1px solid var(--border);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 8%;
    position: sticky;
    top: 0;
    z-index: 10;
}

.logo {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 20px;
    font-weight: 750;
    letter-spacing: -0.5px;
}

.logo-icon {
    width: 40px;
    height: 40px;
    background: linear-gradient(135deg, var(--primary), #7c3aed);
    color: white;
    border-radius: 10px;
    display: grid;
    place-items: center;
    font-size: 20px;
    box-shadow: 0 4px 12px rgba(79, 70, 229, 0.25);
}

.nav-status {
    font-size: 13px;
    font-weight: 600;
    color: #047857;
    background: #d1fae5;
    padding: 7px 14px;
    border-radius: 20px;
    display: flex;
    align-items: center;
    gap: 6px;
}

.pulse-dot {
    width: 8px;
    height: 8px;
    background: #10b981;
    border-radius: 50%;
    animation: pulse 2s infinite;
}

@keyframes pulse {
    0% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.6); }
    70% { box-shadow: 0 0 0 6px rgba(16, 185, 129, 0); }
    100% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0); }
}

/* Success and Error Messages */
.message-container {
    width: 100%;
    max-width: 1120px;
    margin: 20px auto 0;
    padding: 0 20px;
}

.alert {
    padding: 14px 20px;
    border-radius: 10px;
    font-size: 14px;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 10px;
    animation: slideDown 0.3s ease;
}

.alert-success {
    color: #047857;
    background: #d1fae5;
    border: 1px solid #6ee7b7;
}

.alert-error {
    color: #be123c;
    background: #ffe4e6;
    border: 1px solid #fda4af;
}

.alert-icon {
    font-size: 18px;
    font-weight: bold;
}

.alert.hide {
    opacity: 0;
    transform: translateY(-8px);
    transition: all 0.4s ease;
}

@keyframes slideDown {
    from {
        opacity: 0;
        transform: translateY(-10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* Main Section */
.main {
    min-height: calc(100vh - 75px);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px 20px;
}

.container {
    width: 100%;
    max-width: 1160px;
    display: grid;
    grid-template-columns: 1fr 1.45fr;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 24px;
    overflow: hidden;
    box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08);
}

/* Left Panel */
.welcome-panel {
    background: linear-gradient(145deg, #1e1b4b 0%, #312e81 55%, #4338ca 100%);
    color: white;
    padding: 55px 45px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    position: relative;
    overflow: hidden;
}

.welcome-panel::after {
    content: "";
    position: absolute;
    width: 280px;
    height: 280px;
    background: radial-gradient(circle, rgba(129, 140, 248, 0.25) 0%, transparent 70%);
    bottom: -60px;
    right: -60px;
    border-radius: 50%;
    pointer-events: none;
}

.welcome-tag {
    display: inline-block;
    font-size: 11px;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: #c7d2fe;
    background: rgba(255, 255, 255, 0.1);
    padding: 6px 12px;
    border-radius: 6px;
    margin-bottom: 24px;
    font-weight: 700;
    width: fit-content;
}

.welcome-panel h1 {
    font-size: 36px;
    line-height: 1.2;
    margin-bottom: 18px;
    letter-spacing: -0.5px;
}

.welcome-panel p {
    font-size: 15px;
    line-height: 1.75;
    color: #e0e7ff;
}

.welcome-line {
    width: 55px;
    height: 4px;
    background: #818cf8;
    border-radius: 5px;
    margin-top: 30px;
}

.panel-footer {
    margin-top: 40px;
    font-size: 13px;
    color: #a5b4fc;
}

/* Right Panel */
.content-panel {
    padding: 45px 40px;
    display: flex;
    flex-direction: column;
    justify-content: center;
}

.header-group {
    margin-bottom: 28px;
}

.content-panel h2 {
    font-size: 26px;
    font-weight: 700;
    margin-bottom: 6px;
}

.description {
    color: var(--muted);
    font-size: 14.5px;
}

/* Action Cards */
.cards-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px;
}

.card-view-all {
    grid-column: 1 / -1;
}

.action-card {
    background: #ffffff;
    border: 1.5px solid var(--border);
    border-radius: 16px;
    padding: 22px;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
}

.action-card:hover {
    transform: translateY(-4px);
    box-shadow: 0 12px 24px -8px rgba(15, 23, 42, 0.12);
}

.card-icon {
    width: 46px;
    height: 46px;
    border-radius: 12px;
    display: grid;
    place-items: center;
    margin-bottom: 16px;
}

.card-icon svg {
    width: 22px;
    height: 22px;
}

.action-card h3 {
    font-size: 17px;
    font-weight: 700;
    margin-bottom: 6px;
    color: var(--text);
}

.action-card p {
    font-size: 13px;
    color: var(--muted);
    line-height: 1.5;
    margin-bottom: 18px;
}

/* Card Colors */
.card-register:hover { border-color: var(--blue); }
.card-register .card-icon { background: var(--blue-bg); color: var(--blue); }
.card-register .btn-card { background: var(--blue); }
.card-register .btn-card:hover { background: #1d4ed8; }

.card-update:hover { border-color: var(--amber); }
.card-update .card-icon { background: var(--amber-bg); color: var(--amber); }
.card-update .btn-card { background: var(--amber); }
.card-update .btn-card:hover { background: #b45309; }

.card-search:hover { border-color: var(--emerald); }
.card-search .card-icon { background: var(--emerald-bg); color: var(--emerald); }
.card-search .btn-card { background: var(--emerald); }
.card-search .btn-card:hover { background: #047857; }

.card-delete:hover { border-color: var(--rose); }
.card-delete .card-icon { background: var(--rose-bg); color: var(--rose); }
.card-delete .btn-card { background: var(--rose); }
.card-delete .btn-card:hover { background: #be123c; }

.card-view-all:hover { border-color: var(--violet); }
.card-view-all .card-icon { background: var(--violet-bg); color: var(--violet); }
.card-view-all .btn-card { background: var(--violet); }
.card-view-all .btn-card:hover { background: #6d28d9; }

/* Buttons */
form {
    width: 100%;
}

.btn-card {
    width: 100%;
    padding: 11px 14px;
    border: none;
    border-radius: 9px;
    color: white;
    font-size: 13.5px;
    font-weight: 600;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    transition: 0.2s ease;
}

.btn-card:active {
    transform: scale(0.97);
}

.footer-note {
    margin-top: 26px;
    font-size: 12.5px;
    color: var(--muted);
    text-align: center;
}

/* Responsive */
@media (max-width: 900px) {
    .container {
        grid-template-columns: 1fr;
        max-width: 650px;
    }
}

@media (max-width: 560px) {
    .navbar {
        padding: 0 20px;
    }

    .cards-grid {
        grid-template-columns: 1fr;
    }

    .welcome-panel, .content-panel {
        padding: 32px 24px;
    }

    .welcome-panel h1 {
        font-size: 28px;
    }
}
</style>
</head>

<body>

<!-- Navigation -->
<header class="navbar">
    <div class="logo">
        <div class="logo-icon">E</div>
        Employee Portal
    </div>

    <div class="nav-status">
        <span class="pulse-dot"></span>
        System Online
    </div>
</header>

<%
    String success = request.getParameter("success");
    String failed = request.getParameter("failed");
%>

<!-- Success Message -->
<% if (success != null && !success.trim().isEmpty()) { %>

<div class="message-container">
    <div class="alert alert-success" id="successMsg">
        <span class="alert-icon">&#10004;</span>
        <%= success %>
    </div>
</div>

<% } %>

<!-- Failed Message -->
<% if (failed != null && !failed.trim().isEmpty()) { %>

<div class="message-container">
    <div class="alert alert-error" id="failedMsg">
        <span class="alert-icon">&#10006;</span>
        <%= failed %>
    </div>
</div>

<% } %>

<!-- Auto Hide Messages -->
<script>
    setTimeout(function() {

        let messages = document.querySelectorAll(".alert");

        messages.forEach(function(message) {

            message.classList.add("hide");

            setTimeout(function() {
                if (message.parentElement) {
                    message.parentElement.remove();
                }
            }, 400);

        });

    }, 4000);
</script>

<!-- Main Content -->
<main class="main">

    <div class="container">

        <!-- Welcome Panel -->
        <section class="welcome-panel">

            <div>
                <span class="welcome-tag">
                    Employee Management System
                </span>

                <h1>Manage Your Team. Build Your Future.</h1>

                <p>
                    A centralized platform to simplify employee onboarding,
                    record updates, directory lookups, and workforce administration
                    with speed and precision.
                </p>

                <div class="welcome-line"></div>
            </div>

            <div class="panel-footer">
                Quick CRUD Operations • Secure Directory
            </div>

        </section>

        <!-- Action Cards -->
        <section class="content-panel">

            <div class="header-group">
                <h2>Welcome Back!</h2>

                <p class="description">
                    Select an operation below to manage your organization's employee records.
                </p>
            </div>

            <div class="cards-grid">

                <!-- Register -->
                <div class="action-card card-register">

                    <div>
                        <div class="card-icon">
                            <svg viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">

                                <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                                <circle cx="8.5" cy="7" r="4"/>
                                <line x1="20" y1="8" x2="20" y2="14"/>
                                <line x1="23" y1="11" x2="17" y2="11"/>

                            </svg>
                        </div>

                        <h3>Register</h3>
                        <p>Onboard and add a new employee profile to the directory.</p>
                    </div>

                    <form action="ragister.jsp" method="get">
                        <button type="submit" class="btn-card">
                            Add Employee
                            <span>&#8594;</span>
                        </button>
                    </form>

                </div>

                <!-- Update -->
                <div class="action-card card-update">

                    <div>
                        <div class="card-icon">
                            <svg viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">

                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>

                            </svg>
                        </div>

                        <h3>Update</h3>
                        <p>Modify roles, salaries, or contact details for existing staff.</p>
                    </div>

                    <form action="updatePage" method="get">
                        <button type="submit" class="btn-card">
                            Edit Record
                            <span>&#8594;</span>
                        </button>
                    </form>

                </div>

                <!-- Search -->
                <div class="action-card card-search">

                    <div>
                        <div class="card-icon">
                            <svg viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">

                                <circle cx="11" cy="11" r="8"/>
                                <line x1="21" y1="21" x2="16.65" y2="16.65"/>

                            </svg>
                        </div>

                        <h3>Search</h3>
                        <p>Find employee profiles quickly by ID, name, or department.</p>
                    </div>

                    <form action="search.jsp" method="get">
                        <button type="submit" class="btn-card">
                            Find Staff
                            <span>&#8594;</span>
                        </button>
                    </form>

                </div>

                <!-- Delete -->
                <div class="action-card card-delete">

                    <div>
                        <div class="card-icon">
                            <svg viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">

                                <polyline points="3 6 5 6 21 6"/>
                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/>
                                <line x1="10" y1="11" x2="10" y2="17"/>
                                <line x1="14" y1="11" x2="14" y2="17"/>

                            </svg>
                        </div>

                        <h3>Delete</h3>
                        <p>Remove inactive or offboarded records from the system.</p>
                    </div>

                    <form action="delete.jsp" method="get">
                        <button type="submit" class="btn-card">
                            Remove Record
                            <span>&#8594;</span>
                        </button>
                    </form>

                </div>

                <!-- View All Data -->
                <div class="action-card card-view-all">

                    <div>
                        <div class="card-icon">
                            <svg viewBox="0 0 24 24" fill="none"
                                stroke="currentColor" stroke-width="2"
                                stroke-linecap="round" stroke-linejoin="round">

                                <line x1="8" y1="6" x2="21" y2="6"/>
                                <line x1="8" y1="12" x2="21" y2="12"/>
                                <line x1="8" y1="18" x2="21" y2="18"/>
                                <line x1="3" y1="6" x2="3.01" y2="6"/>
                                <line x1="3" y1="12" x2="3.01" y2="12"/>
                                <line x1="3" y1="18" x2="3.01" y2="18"/>

                            </svg>
                        </div>

                        <h3>View All Data</h3>
                        <p>Browse the complete directory of all employees in a single table.</p>
                    </div>

                    <form action="viewAll" method="get">
                        <button type="submit" class="btn-card">
                            View All Employees
                            <span>&#8594;</span>
                        </button>
                    </form>

                </div>

            </div>

            <div class="footer-note">
                Employee Management Portal &copy; 2026
            </div>

        </section>

    </div>

</main>

</body>
</html>