
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employee Registration | Employee Portal</title>

<style>
:root {
    --primary: #dc2626;
    --primary-dark: #b91c1c;
    --primary-soft: #fef2f2;
    --bg: #f8fafc;
    --white: #ffffff;
    --text: #0f172a;
    --muted: #64748b;
    --border: #e2e8f0;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    background: var(--bg);
    color: var(--text);
    min-height: 100vh;
}

/* Navbar */
.navbar {
    height: 72px;
    background: white;
    border-bottom: 1px solid var(--border);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 8%;
}

.logo {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 19px;
    font-weight: 700;
}

.logo-icon {
    width: 38px;
    height: 38px;
    background: var(--primary);
    color: white;
    border-radius: 9px;
    display: grid;
    place-items: center;
    font-weight: 800;
}

.back-link {
    text-decoration: none;
    color: var(--muted);
    font-size: 14px;
    font-weight: 600;
}

.back-link:hover {
    color: var(--primary);
}

/* Main */
.main {
    padding: 40px 20px;
}

.container {
    max-width: 850px;
    margin: auto;
    background: white;
    border: 1px solid var(--border);
    border-radius: 15px;
    padding: 35px 40px;
    box-shadow: 0 10px 30px rgba(15, 23, 42, 0.04);
}

/* Header */
.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    padding-bottom: 25px;
    border-bottom: 1px solid var(--border);
}

.header h1 {
    font-size: 25px;
    margin-bottom: 7px;
}

.header p {
    font-size: 14px;
    color: var(--muted);
}

.badge {
    color: var(--primary);
    background: var(--primary-soft);
    padding: 8px 13px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
}

/* Sections */
.section-label {
    font-size: 12px;
    font-weight: 750;
    letter-spacing: 1px;
    text-transform: uppercase;
    color: var(--primary);
    margin: 28px 0 16px;
}

.grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 18px 22px;
}

.field {
    display: flex;
    flex-direction: column;
}

.span-2 {
    grid-column: 1 / -1;
}

label {
    font-size: 13px;
    font-weight: 600;
    color: #334155;
    margin-bottom: 7px;
}

.req {
    color: var(--primary);
}

/* Inputs */
input[type="text"],
input[type="email"],
input[type="tel"],
input[type="number"],
select,
textarea {
    width: 100%;
    padding: 12px 13px;
    font-size: 14px;
    color: var(--text);
    background: white;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    outline: none;
    transition: 0.2s;
}

input:focus,
select:focus,
textarea:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(220, 38, 38, 0.10);
}

input::placeholder,
textarea::placeholder {
    color: #94a3b8;
}

textarea {
    min-height: 90px;
    resize: vertical;
}

/* Employment pills */
.pills {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
}

.pill {
    cursor: pointer;
    position: relative;
}

.pill input {
    position: absolute;
    opacity: 0;
}

.pill span {
    display: inline-block;
    padding: 9px 17px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 13px;
    color: #334155;
    transition: 0.2s;
}

.pill input:checked + span {
    color: var(--primary);
    border-color: var(--primary);
    background: var(--primary-soft);
}

.pill input:focus-visible + span {
    outline: 2px solid var(--primary);
    outline-offset: 3px;
}

/* Buttons */
.actions {
    margin-top: 30px;
    padding-top: 22px;
    border-top: 1px solid var(--border);
    display: flex;
    justify-content: flex-end;
    gap: 12px;
}

button {
    padding: 12px 23px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 650;
    cursor: pointer;
    transition: 0.2s;
}

.btn-reset {
    color: #475569;
    background: white;
    border: 1px solid var(--border);
}

.btn-reset:hover {
    background: #f1f5f9;
}

.btn-primary {
    background: var(--primary);
    color: white;
    border: 1px solid var(--primary);
}

.btn-primary:hover {
    background: var(--primary-dark);
    transform: translateY(-1px);
    box-shadow: 0 5px 12px rgba(220, 38, 38, 0.18);
}

.footer {
    text-align: center;
    color: var(--muted);
    font-size: 12px;
    margin-top: 25px;
}

/* Mobile */
@media(max-width: 600px) {
    .navbar {
        padding: 0 18px;
    }

    .main {
        padding: 22px 12px;
    }

    .container {
        padding: 25px 18px;
    }

    .header {
        flex-direction: column;
        align-items: flex-start;
    }

    .grid {
        grid-template-columns: 1fr;
    }

    .span-2 {
        grid-column: auto;
    }

    .actions {
        flex-direction: column-reverse;
    }

    .actions button {
        width: 100%;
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

    <a href="index.jsp" class="back-link">
        ← Back to Home
    </a>

</header>

<!-- Registration Form -->
<main class="main">

<div class="container">

    <div class="header">
        <div>
            <h1>Employee Registration</h1>
            <p>Add a new team member to your organization.</p>
        </div>

        <span class="badge">HR Onboarding</span>
    </div>

    <form action="register" method="post">

        <!-- Identity -->
        <div class="section-label">
            Identity & Contact
        </div>

        <div class="grid">

            <div class="field">
                <label for="name">
                    Full Name <span class="req">*</span>
                </label>

                <input type="text" id="name" name="name"
                    placeholder="Rohan Sharma" required>
            </div>

            <div class="field">
                <label for="no">
                    Phone Number <span class="req">*</span>
                </label>

                <input type="tel" id="no" name="no"
                    placeholder="9876543210"
                    pattern="[0-9]{10}"
                    title="Enter a 10-digit mobile number"
                    required>
            </div>

            <div class="field span-2">
                <label for="email">
                    Work Email <span class="req">*</span>
                </label>

                <input type="email" id="email" name="email"
                    placeholder="rohan.sharma@company.com"
                    required>
            </div>

        </div>

        <!-- Employment -->
        <div class="section-label">
            Role & Compensation
        </div>

        <div class="grid">

            <div class="field">
                <label for="department">
                    Department <span class="req">*</span>
                </label>

                <select id="department" name="department" required>
                    <option value="" disabled selected>Select department</option>
                    <option value="Engineering">Engineering</option>
                    <option value="Product">Product</option>
                    <option value="Design">Design</option>
                    <option value="HR">Human Resources</option>
                    <option value="Finance">Finance</option>
                    <option value="Sales">Sales</option>
                </select>
            </div>

            <div class="field">
                <label for="designation">
                    Role <span class="req">*</span>
                </label>

                <select id="designation" name="designation" required>
                    <option value="" disabled selected>Select role</option>
                    <option value="Software Engineer">Software Engineer</option>
                    <option value="Senior Software Engineer">Senior Software Engineer</option>
                    <option value="Tech Lead">Tech Lead</option>
                    <option value="QA Analyst">QA Analyst</option>
                    <option value="HR Executive">HR Executive</option>
                    <option value="Operations Manager">Operations Manager</option>
                </select>
            </div>

            <div class="field">
                <label for="location">
                    Location <span class="req">*</span>
                </label>

                <select id="location" name="location" required>
                    <option value="" disabled selected>Select location</option>
                    <option value="Pune">Pune</option>
                    <option value="Mumbai">Mumbai</option>
                    <option value="Bengaluru">Bengaluru</option>
                    <option value="Hyderabad">Hyderabad</option>
                    <option value="Remote">Remote</option>
                </select>
            </div>

            <div class="field">
                <label for="salary">
                    Annual CTC (INR) <span class="req">*</span>
                </label>

                <input type="number" id="salary" name="salary"
                    placeholder="650000"
                    min="0" step="1000" required>
            </div>

            <div class="field span-2">
                <label>
                    Employment Type <span class="req">*</span>
                </label>

                <div class="pills">

                    <label class="pill">
                        <input type="radio" name="employmentType"
                            value="Full-Time" checked>
                        <span>Full-Time</span>
                    </label>

                    <label class="pill">
                        <input type="radio" name="employmentType"
                            value="Part-Time">
                        <span>Part-Time</span>
                    </label>

                    <label class="pill">
                        <input type="radio" name="employmentType"
                            value="Contract">
                        <span>Contract</span>
                    </label>

                    <label class="pill">
                        <input type="radio" name="employmentType"
                            value="Intern">
                        <span>Intern</span>
                    </label>

                </div>
            </div>

        </div>

        <!-- Address -->
        <div class="section-label">
            Address Information
        </div>

        <div class="grid">

            <div class="field span-2">
                <label for="address">
                    Residential Address
                </label>

                <textarea id="address" name="address"
                    placeholder="Street, city, PIN code"></textarea>
            </div>

        </div>

        <!-- Actions -->
        <div class="actions">

            <button type="reset" class="btn-reset">
                Reset Form
            </button>

            <button type="submit" class="btn-primary">
                Register Employee →
            </button>

        </div>

    </form>

    <div class="footer">
        Employee Management Portal &copy; 2026
    </div>

</div>

</main>

</body>
</html>
