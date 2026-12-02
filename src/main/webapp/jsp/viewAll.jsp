<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employee Portal | View All Employees</title>

<style>
:root {
    --primary: #4f46e5;
    --violet: #7c3aed;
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
    background: linear-gradient(135deg, var(--primary), var(--violet));
    color: white;
    border-radius: 10px;
    display: grid;
    place-items: center;
    font-size: 20px;
}

.back-btn {
    text-decoration: none;
    background: var(--primary);
    color: white;
    padding: 9px 16px;
    border-radius: 9px;
    font-size: 13.5px;
    font-weight: 600;
    transition: 0.2s ease;
}

.back-btn:hover {
    background: #3730a3;
}

.main {
    max-width: 1120px;
    margin: 40px auto;
    padding: 0 20px;
}

.card {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 20px;
    padding: 32px;
    box-shadow: 0 16px 40px rgba(15, 23, 42, 0.06);
}

.card-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 12px;
    margin-bottom: 24px;
}

.card-header h1 {
    font-size: 24px;
    font-weight: 700;
}

.card-header p {
    color: var(--muted);
    font-size: 14px;
}

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border: 1px solid var(--border);
    border-radius: 12px;
}

table {
    width: 100%;
    border-collapse: collapse;
    text-align: left;
}

thead {
    background: #f8fafc;
    border-bottom: 1.5px solid var(--border);
}

th, td {
    padding: 14px 18px;
    font-size: 14px;
}

th {
    font-weight: 700;
    color: var(--text);
}

tbody tr {
    border-bottom: 1px solid var(--border);
    transition: background 0.15s ease;
}

tbody tr:last-child {
    border-bottom: none;
}

tbody tr:hover {
    background: #f8fafc;
}

.badge {
    display: inline-block;
    background: #f5f3ff;
    color: var(--violet);
    font-weight: 600;
    font-size: 12.5px;
    padding: 4px 10px;
    border-radius: 999px;
}

.toolbar { display:flex; gap:10px; align-items:center; flex-wrap:wrap; margin: 0 0 20px; }
.toolbar input { padding:10px 12px; border:1px solid var(--border); border-radius:8px; min-width:240px; }
.toolbar button, .row-delete { border:0; border-radius:8px; padding:10px 14px; color:white; background:var(--primary); cursor:pointer; font-weight:600; }
.row-delete { background:#e11d48; padding:7px 10px; }
.notice { margin-bottom:16px; padding:12px 14px; border-radius:9px; background:#ecfdf5; color:#047857; }
.notice.error { background:#fff1f2; color:#be123c; }
.empty-state {
    text-align: center;
    padding: 36px 16px;
    color: var(--muted);
    font-size: 14.5px;
}
</style>
</head>
<body>

<header class="navbar">
    <div class="logo">
        <div class="logo-icon">E</div>
        Employee Portal
    </div>
    <a href="index.jsp" class="back-btn">&larr; Back to Dashboard</a>
</header>

<main class="main">
    <div class="card">
        <div class="card-header">
            <div>
                <h1>All Employees</h1>
                <p>Complete directory of registered employees.</p>
            </div>
        </div>
        <c:if test="${not empty success}"><div class="notice"><c:out value="${success}" /></div></c:if>
        <c:if test="${not empty failed}"><div class="notice error"><c:out value="${failed}" /></div></c:if>
        <form class="toolbar" action="search" method="get">
            <input type="email" name="email" placeholder="Enter employee email" required>
            <button type="submit">View Data by Email</button>
        </form>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Designation</th>
                        <th>Delete</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty empList}">
                            <c:forEach var="emp" items="${empList}">
                                <tr>
                                    <td><c:out value="${emp.name}" /></td>
                                    <td><c:out value="${emp.email}" /></td>
                                    <td><span class="badge"><c:out value="${emp.designation}" /></span></td>
                                    <td><form action="delete" method="post" onsubmit="return confirm('Delete this employee record?');">
                                        <input type="hidden" name="email" value="${emp.email}">
                                        <button class="row-delete" type="submit">Delete</button>
                                    </form></td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="4" class="empty-state">No employee records found.</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</main>

</body>
</html>
