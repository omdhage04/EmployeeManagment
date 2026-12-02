<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Employee Portal | Delete Record</title>

<style>
:root {
    --primary: #4f46e5;
    --rose: #e11d48;
    --rose-dark: #be123c;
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
    max-width: 500px;
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: 24px;
    overflow: hidden;
    box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08);
}

/* Top Danger Header Strip */
.card-header {
    background: linear-gradient(135deg, #881337 0%, #be123c 100%);
    color: white;
    padding: 32px 35px;
    text-align: center;
    position: relative;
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
    color: #ffe4e6;
}

.card-header h1 {
    font-size: 24px;
    font-weight: 700;
    margin-bottom: 6px;
}

.card-header p {
    font-size: 14px;
    color: #fecdd3;
}

/* Form Body */
.card-body {
    padding: 35px;
}

/* Warning Box */
.warning-box {
    background: var(--rose-bg);
    border: 1px solid var(--rose-border);
    border-radius: 12px;
    padding: 14px 16px;
    display: flex;
    align-items: flex-start;
    gap: 12px;
    margin-bottom: 24px;
}

.warning-box svg {
    width: 20px;
    height: 20px;
    color: var(--rose);
    flex-shrink: 0;
    margin-top: 2px;
}

.warning-box p {
    font-size: 13px;
    color: #9f1239;
    line-height: 1.5;
}

/* Input Groups */
.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    font-size: 13.5px;
    font-weight: 600;
    color: var(--text);
    margin-bottom: 8px;
}

.input-wrapper {
    position: relative;
}

.input-wrapper input {
    width: 100%;
    padding: 13px 16px;
    border: 1.5px solid var(--border);
    border-radius: 10px;
    font-size: 14.5px;
    color: var(--text);
    background: #f8fafc;
    transition: all 0.2s ease;
}

.input-wrapper input:focus {
    outline: none;
    background: #ffffff;
    border-color: var(--rose);
    box-shadow: 0 0 0 4px rgba(225, 29, 72, 0.12);
}

/* Confirmation Checkbox */
.confirm-check {
    display: flex;
    align-items: center;
    gap: 10px;
    margin-bottom: 26px;
    cursor: pointer;
    user-select: none;
}

.confirm-check input[type="checkbox"] {
    width: 18px;
    height: 18px;
    accent-color: var(--rose);
    cursor: pointer;
}

.confirm-check span {
    font-size: 13.5px;
    color: var(--muted);
}

/* Action Buttons */
.btn-group {
    display: flex;
    gap: 12px;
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

.btn-delete {
    flex: 1.5;
    padding: 13px;
    border: none;
    border-radius: 10px;
    background: var(--rose);
    color: white;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    transition: 0.2s ease;
    box-shadow: 0 4px 12px rgba(225, 29, 72, 0.25);
}

.btn-delete:hover {
    background: var(--rose-dark);
    transform: translateY(-1px);
}

.btn-delete:active {
    transform: scale(0.98);
}

.footer-note {
    margin-top: 24px;
    font-size: 12px;
    color: var(--muted);
    text-align: center;
}

@media (max-width: 500px) {
    .navbar { padding: 0 20px; }
    .card-body, .card-header { padding: 26px 22px; }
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
                    <polyline points="3 6 5 6 21 6"/>
                    <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/>
                    <line x1="10" y1="11" x2="10" y2="17"/>
                    <line x1="14" y1="11" x2="14" y2="17"/>
                </svg>
            </div>
            <h1>Delete Employee</h1>
            <p>Remove an employee record permanently from the system</p>
        </div>

        <!-- Body -->
        <div class="card-body">

            <div class="warning-box">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/>
                    <line x1="12" y1="9" x2="12" y2="13"/>
                    <line x1="12" y1="17" x2="12.01" y2="17"/>
                </svg>
                <p>
                    <strong>Permanent Action:</strong> Deleting an employee will erase all associated profile data from the database. This cannot be undone.
                </p>
            </div>

            <!-- Form with action="delete" -->
            <form action="delete" method="post" >

                <div class="form-group">
                    <label for="email">Employee Email <span style="color: var(--rose);">*</span></label>
                    <div class="input-wrapper">
                        <input type="email" id="email" name="email" placeholder="e.g., name@company.com" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="reason">Reason for Removal (Optional)</label>
                    <div class="input-wrapper">
                        <input type="text" id="reason" name="reason" placeholder="e.g., Resigned, Contract Ended">
                    </div>
                </div>

                <label class="confirm-check">
                    <input type="checkbox" required>
                    <span>I confirm that I want to permanently delete this record.</span>
                </label>

                <div class="btn-group">
                    <a href="index.jsp" class="btn-cancel">Cancel</a>
                    <button type="submit" class="btn-delete">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="3 6 5 6 21 6"/>
                            <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"/>
                        </svg>
                        Delete Record
                    </button>
                </div>

            </form>

            <div class="footer-note">
                Employee Management Portal &copy; 2026
            </div>

        </div>

    </div>

</main>

</body>
</html>