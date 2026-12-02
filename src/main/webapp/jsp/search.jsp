
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<%@ page import="Entity.Employee" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Employee Portal | View Employees</title>

<style>

:root {
    --primary: #4f46e5;
    --emerald: #059669;
    --emerald-dark: #047857;
    --emerald-bg: #ecfdf5;
    --emerald-border: #a7f3d0;
    --rose: #e11d48;
    --rose-bg: #fff1f2;
    --rose-border: #fecdd3;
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
    font-family: 'Segoe UI', system-ui, sans-serif;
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
    background: rgba(255,255,255,0.95);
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
}

/* Main */

.main {
    min-height: calc(100vh - 75px);
    padding: 40px 20px;
}

.page-container {
    width: 100%;
    max-width: 1250px;
    margin: auto;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 24px;
    overflow: hidden;
    box-shadow: 0 20px 50px rgba(15,23,42,0.08);
}

/* Header */

.card-header {
    background: linear-gradient(135deg, #064e3b, #059669);
    color: white;
    padding: 32px;
    text-align: center;
}

.card-header h1 {
    font-size: 26px;
    margin-bottom: 8px;
}

.card-header p {
    font-size: 14px;
    color: #a7f3d0;
}

/* Body */

.card-body {
    padding: 35px;
}

/* Search */

.search-form {
    display: flex;
    gap: 12px;
    margin-bottom: 25px;
}

.search-form input {
    flex: 1;
    padding: 13px 16px;
    border: 1.5px solid var(--border);
    border-radius: 10px;
    font-size: 14px;
}

.search-form input:focus {
    outline: none;
    border-color: var(--emerald);
    box-shadow: 0 0 0 4px rgba(5,150,105,0.12);
}

.btn-search {
    padding: 13px 25px;
    border: none;
    border-radius: 10px;
    background: var(--emerald);
    color: white;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
}

.btn-search:hover {
    background: var(--emerald-dark);
}

/* Error */

.alert-error {
    background: var(--rose-bg);
    border: 1px solid var(--rose-border);
    color: #9f1239;
    padding: 14px 16px;
    border-radius: 12px;
    font-size: 13.5px;
    margin-bottom: 15px;
}

/* Employee Details */

.result-card {
    border: 1.5px solid var(--emerald-border);
    background: #f8fafc;
    border-radius: 16px;
    overflow: hidden;
    margin: 20px 0;
}

.result-banner {
    background: var(--emerald-bg);
    border-bottom: 1px solid var(--emerald-border);
    padding: 16px 22px;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.result-banner h2 {
    font-size: 18px;
    color: #065f46;
}

.badge-dept {
    font-size: 12px;
    font-weight: 700;
    color: var(--emerald-dark);
    background: #d1fae5;
    padding: 5px 12px;
    border-radius: 20px;
}

.details-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px;
    padding: 22px;
}

.detail-item {
    background: white;
    padding: 12px 15px;
    border-radius: 10px;
    border: 1px solid var(--border);
}

.detail-item.full-width {
    grid-column: span 2;
}

.detail-label {
    font-size: 11px;
    text-transform: uppercase;
    color: var(--muted);
    font-weight: 700;
    margin-bottom: 5px;
}

.detail-value {
    font-size: 14px;
    font-weight: 600;
    word-break: break-word;
}

/* Employee Table */

.employee-table-section {
    margin-top: 35px;
    border: 1px solid var(--border);
    border-radius: 16px;
    overflow: hidden;
}

.table-heading {
    padding: 20px 22px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    border-bottom: 1px solid var(--border);
}

.table-heading h2 {
    font-size: 19px;
}

.table-count {
    background: var(--emerald-bg);
    color: var(--emerald-dark);
    padding: 7px 13px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 700;
}

.table-wrapper {
    width: 100%;
    overflow-x: auto;
}

.employee-table {
    width: 100%;
    min-width: 1100px;
    border-collapse: collapse;
}

.employee-table thead {
    background: #f8fafc;
}

.employee-table th {
    padding: 16px;
    text-align: left;
    color: var(--muted);
    font-size: 12px;
    text-transform: uppercase;
    white-space: nowrap;
}

.employee-table td {
    padding: 15px 16px;
    border-top: 1px solid var(--border);
    font-size: 13px;
    white-space: nowrap;
}

.employee-table tbody tr:hover {
    background: #f8fafc;
}

.employee-table .salary {
    color: var(--emerald-dark);
    font-weight: 700;
}

.no-records {
    text-align: center;
    padding: 30px !important;
    color: var(--muted);
}

/* Footer */

.footer-note {
    margin-top: 30px;
    font-size: 12px;
    color: var(--muted);
    text-align: center;
}

@media(max-width: 600px) {

    .navbar {
        padding: 0 20px;
    }

    .card-body {
        padding: 22px 15px;
    }

    .search-form {
        flex-direction: column;
    }

    .details-grid {
        grid-template-columns: 1fr;
    }

    .detail-item.full-width {
        grid-column: span 1;
    }

    .card-header h1 {
        font-size: 22px;
    }

}

</style>

</head>

<body>

<!-- Navbar -->

<header class="navbar">

    <a href="index.jsp" class="logo">
        <div class="logo-icon">E</div>
        Employee Portal
    </a>

    <a href="index.jsp" class="btn-back">
        ← Dashboard
    </a>

</header>


<main class="main">

<div class="page-container">

    <!-- Header -->

    <div class="card-header">

        <h1>Employee Management</h1>

        <p>Search and manage your organization's employee records</p>

    </div>


    <div class="card-body">


        <!-- Search Form -->

        <form action="search" method="post" class="search-form">

            <input
                type="email"
                name="email"
                placeholder="Enter employee email"
                required>

            <button type="submit" class="btn-search">
                Search Employee
            </button>

        </form>


        <!-- Search Result -->

        <%

            String errorMsg =
                (String) request.getAttribute("errorMsg");

            Employee emp =
                (Employee) request.getAttribute("emp");

            if (errorMsg != null) {

        %>

            <div class="alert-error">
                <%= errorMsg %>
            </div>

        <%

            } else if (emp != null) {

        %>

            <div class="result-card">

                <div class="result-banner">

                    <h2><%= emp.getName() %></h2>

                    <span class="badge-dept">
                        <%= emp.getDepartment() %>
                    </span>

                </div>


                <div class="details-grid">

                    <div class="detail-item">
                        <div class="detail-label">Email Address</div>
                        <div class="detail-value">
                            <%= emp.getEmail() %>
                        </div>
                    </div>

                    <div class="detail-item">
                        <div class="detail-label">Phone Number</div>
                        <div class="detail-value">
                            <%= emp.getNo() %>
                        </div>
                    </div>

                    <div class="detail-item">
                        <div class="detail-label">Designation</div>
                        <div class="detail-value">
                            <%= emp.getDesignation() %>
                        </div>
                    </div>

                    <div class="detail-item">
                        <div class="detail-label">Salary</div>
                        <div class="detail-value">
                            ₹ <%= emp.getSalary() %>
                        </div>
                    </div>

                    <div class="detail-item full-width">
                        <div class="detail-label">Work Location</div>
                        <div class="detail-value">
                            <%= emp.getLocation() %>
                        </div>
                    </div>

                    <div class="detail-item full-width">
                        <div class="detail-label">Residential Address</div>
                        <div class="detail-value">
                            <%= emp.getAddress() %>
                        </div>
                    </div>

                </div>

            </div>

        <%

            }

        %>


        <!-- All Employee Records -->

        <%

            List<Employee> employees =
                (List<Employee>) request.getAttribute("employees");

            int totalEmployees =
                (employees == null) ? 0 : employees.size();

        %>


        <div class="employee-table-section">

            <div class="table-heading">

                <h2>All Employee Records</h2>

                <span class="table-count">

                    Total Employees: <%= totalEmployees %>

                </span>

            </div>


            <div class="table-wrapper">

                <table class="employee-table">

                    <thead>

                        <tr>
                            <th>Sr. No.</th>
                            <th>Name</th>
                            <th>Phone Number</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Designation</th>
                            <th>Salary</th>
                            <th>Location</th>
                            <th>Address</th>
                        </tr>

                    </thead>


                    <tbody>

                    <%

                        if (employees != null && !employees.isEmpty()) {

                            int i = 1;

                            for (Employee e : employees) {

                    %>

                        <tr>

                            <td><%= i++ %></td>

                            <td><%= e.getName() %></td>

                            <td><%= e.getNo() %></td>

                            <td><%= e.getEmail() %></td>

                            <td><%= e.getDepartment() %></td>

                            <td><%= e.getDesignation() %></td>

                            <td class="salary">
                                ₹ <%= e.getSalary() %>
                            </td>

                            <td><%= e.getLocation() %></td>

                            <td><%= e.getAddress() %></td>

                        </tr>

                    <%

                            }

                        } else {

                    %>

                        <tr>

                            <td colspan="9" class="no-records">

                                No employee records found.

                            </td>

                        </tr>

                    <%

                        }

                    %>

                    </tbody>

                </table>

            </div>

        </div>


        <!-- Footer -->

        <div class="footer-note">

            Employee Management Portal &copy; 2026

        </div>


    </div>

</div>

</main>

</body>

</html>