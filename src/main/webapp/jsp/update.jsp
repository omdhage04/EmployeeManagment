<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Employee Portal | Update Record</title>

<style>
:root {
    --primary: #4f46e5;
    --amber: #d97706;
    --amber-dark: #b45309;
    --amber-bg: #fffbeb;
    --amber-border: #fde68a;
    --background: #f1f5f9;
    --surface: #ffffff;
    --text: #0f172a;
    --muted: #64748b;
    --border: #e2e8f0;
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
    text-decoration: none;
    color: var(--text);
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

.btn-back {
    font-size: 13.5px;
    font-weight: 600;
    color: var(--muted);
    background: #f8fafc;
    border: 1px solid var(--border);
    padding: 8px 16px;
    border-radius: 10px;
    text-decoration: none;
    display: flex;
    align-items: center;
    gap: 6px;
    transition: 0.2s ease;
}

.btn-back:hover {
    color: var(--text);
    background: #e2e8f0;
}

/* Main Content */
.main {
    min-height: calc(100vh - 75px);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px 20px;
}

.card-container {
    width: 100%;
    max-width: 680px;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 24px;
    overflow: hidden;
    box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08);
}

/* Top Amber Header */
.card-header {
    background: linear-gradient(135deg, #78350f 0%, #d97706 100%);
    color: white;
    padding: 32px 35px;
    text-align: center;
}

.header-icon {
    width: 56px;
    height: 56px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(4px);
    border-radius: 16px;
    display: grid;
    place-items: center;
    margin: 0 auto 16px;
}

.header-icon svg {
    width: 28px;
    height: 28px;
    color: #fef3c7;
}

.card-header h1 {
    font-size: 24px;
    font-weight: 700;
    margin-bottom: 6px;
}

.card-header p {
    font-size: 14px;
    color: #fde68a;
}

/* Form Body */
.card-body {
    padding: 35px;
}

.info-box {
    background: var(--amber-bg);
    border: 1px solid var(--amber-border);
    border-radius: 12px;
    padding: 13px 16px;
    font-size: 13px;
    color: #92400e;
    margin-bottom: 24px;
    line-height: 1.5;
}

.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px;
}

.form-group {
    display: flex;
    flex-direction: column;
}

.form-group.full-width {
    grid-column: span 2;
}

.form-group label {
    font-size: 13.5px;
    font-weight: 600;
    color: var(--text);
    margin-bottom: 7px;
}

.form-group input {
    width: 100%;
    padding: 12px 15px;
    border: 1.5px solid var(--border);
    border-radius: 10px;
    font-size: 14px;
    color: var(--text);
    background: #f8fafc;
    transition: all 0.2s ease;
}

.form-group input:focus {
    outline: none;
    background: #ffffff;
    border-color: var(--amber);
    box-shadow: 0 0 0 4px rgba(217, 119, 6, 0.12);
}

/* Action Buttons */
.btn-group {
    display: flex;
    gap: 12px;
    margin-top: 28px;
}

.btn-cancel {
    flex: 1;
    padding: 13px;
    border: 1.5px solid var(--border);
    border-radius: 10px;
    background: white;
    color: var(--text);
    font-size: 14px;
    font-weight: 600;
    text-align: center;
    text-decoration: none;
    transition: 0.2s ease;
}

.btn-cancel:hover {
    background: #f1f5f9;
}

.btn-update {
    flex: 1.5;
    padding: 13px;
    border: none;
    border-radius: 10px;
    background: var(--amber);
    color: white;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    transition: 0.2s ease;
    box-shadow: 0 4px 12px rgba(217, 119, 6, 0.25);
}

.btn-update:hover {
    background: var(--amber-dark);
    transform: translateY(-1px);
}

.btn-update:active {
    transform: scale(0.98);
}

.footer-note {
    margin-top: 24px;
    font-size: 12px;
    color: var(--muted);
    text-align: center;
}

@media (max-width: 600px) {
    .navbar { padding: 0 20px; }
    .card-body, .card-header { padding: 26px 20px; }
    .form-grid { grid-template-columns: 1fr; }
    .form-group.full-width { grid-column: span 1; }
    .btn-group { flex-direction: column-reverse; }
}
</style>
</head>

<body>

<!-- Navigation -->
<header class="navbar">
    <a href="index.jsp" class="logo">
        <div class="logo-icon">E</div>
        Employee Portal
    </a>

    <a href="index.jsp" class="btn-back">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M19 12H5"/><path d="m12 19-7-7 7-7"/>
        </svg>
        Dashboard
    </a>
</header>

<!-- Main Content -->
<main class="main">

    <div class="card-container">

        <!-- Header -->
        <div class="card-header">
            <div class="header-icon">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                </svg>
            </div>
            <h1>Update Employee Details</h1>
            <p>Enter the target employee's email and updated profile fields</p>
        </div>

        <!-- Body -->
        <div class="card-body">

            <div class="info-box">
                <strong>Lookup Key:</strong> Enter the existing <strong>Email</strong> to locate the employee record, and fill in the updated values for all fields.
            </div>

            <%
                Entity.Employee emp = (Entity.Employee) request.getAttribute("emp");
                String lookupEmail = (String) request.getAttribute("lookupEmail");
                if (lookupEmail == null) lookupEmail = "";
            %>
            <% if (request.getAttribute("errorMsg") != null) { %>
                <div class="info-box" role="alert"><strong><%= request.getAttribute("errorMsg") %></strong></div>
            <% } %>

            <% if (emp == null) { %>
                <form action="${pageContext.request.contextPath}/findEmployeeForUpdate" method="post">
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label for="lookupEmail">Employee email</label>
                            <input type="email" id="lookupEmail" name="email" value="<%= lookupEmail %>"
                                   placeholder="e.g. om@company.com" required>
                        </div>
                    </div>
                    <div class="btn-group">
                        <a href="${pageContext.request.contextPath}/index.jsp" class="btn-cancel">Cancel</a>
                        <button type="submit" class="btn-update">Find Employee</button>
                    </div>
                </form>
            <% } else { %>
                <div class="info-box">Employee record mila. Details edit karke Update Record par click karein.</div>
                <form action="${pageContext.request.contextPath}/update" method="post">
                    <div class="form-grid">
                        <div class="form-group full-width">
                            <label for="email">Employee Email (record key)</label>
                            <input type="email" id="email" name="email" value="<%= emp.getEmail() %>" readonly required>
                        </div>
                        <div class="form-group">
                            <label for="name">Full Name</label>
                            <input type="text" id="name" name="name" value="<%= emp.getName() %>" required>
                        </div>
                        <div class="form-group">
                            <label for="no">Phone Number</label>
                            <input type="text" id="no" name="no" value="<%= emp.getNo() %>" required>
                        </div>
                        <div class="form-group">
                            <label for="department">Department</label>
                            <input type="text" id="department" name="department" value="<%= emp.getDepartment() %>" required>
                        </div>
                        <div class="form-group">
                            <label for="designation">Designation</label>
                            <input type="text" id="designation" name="designation" value="<%= emp.getDesignation() %>" required>
                        </div>
                        <div class="form-group">
                            <label for="salary">Salary</label>
                            <input type="number" step="0.01" id="salary" name="salary" value="<%= emp.getSalary() %>" required>
                        </div>
                        <div class="form-group">
                            <label for="location">Work Location</label>
                            <input type="text" id="location" name="location" value="<%= emp.getLocation() %>" required>
                        </div>
                        <div class="form-group full-width">
                            <label for="address">Residential Address</label>
                            <input type="text" id="address" name="address" value="<%= emp.getAddress() %>" required>
                        </div>
                    </div>
                    <div class="btn-group">
                        <a href="${pageContext.request.contextPath}/updatePage" class="btn-cancel">Search Another</a>
                        <button type="submit" class="btn-update">Update Record</button>
                    </div>
                </form>
            <% } %>

            <div class="footer-note">
                Employee Management Portal &copy; 2026
            </div>

        </div>

    </div>

</main>

</body>
</html>