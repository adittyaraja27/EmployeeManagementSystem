
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
    if (session.getAttribute("user") == null ||
        !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | Employee Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            background: #090e1a;
            color: #f8fafc;
            font-family: 'Inter', sans-serif;
        }

        .sidebar {
            width: 250px;
            min-height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: #111a2b;
            border-right: 1px solid #26344d;
            padding: 28px 18px;
        }

        .brand {
            font-size: 19px;
            font-weight: 800;
            letter-spacing: -0.5px;
            padding: 0 12px;
            margin-bottom: 45px;
        }

        .brand span {
            color: #3b82f6;
        }

        .nav-label {
            color: #64748b;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.2px;
            padding: 0 12px;
            margin-bottom: 12px;
        }

        .nav-link-custom {
            display: block;
            color: #94a3b8;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 9px;
            margin-bottom: 7px;
            font-size: 14px;
            font-weight: 500;
            transition: 0.2s;
        }

        .nav-link-custom:hover,
        .nav-link-custom.active {
            background: #1e3a6b;
            color: #ffffff;
        }

        .main-content {
            margin-left: 250px;
            padding: 35px 40px;
        }

        .topbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 45px;
        }

        .page-title {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -0.7px;
        }

        .page-subtitle {
            color: #94a3b8;
            font-size: 13px;
            margin-top: 5px;
        }

        .admin-profile {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .avatar {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #1d4ed8;
            border-radius: 12px;
            font-weight: 700;
        }

        .profile-name {
            font-size: 13px;
            font-weight: 600;
        }

        .profile-role {
            font-size: 11px;
            color: #94a3b8;
        }

        .welcome-card {
            padding: 30px;
            border-radius: 17px;
            background: linear-gradient(115deg, #172f5b, #1d4ed8);
            margin-bottom: 35px;
        }

        .welcome-card h2 {
            font-size: 23px;
            font-weight: 700;
            margin-bottom: 9px;
        }

        .welcome-card p {
            color: #dbeafe;
            font-size: 13px;
            margin-bottom: 0;
        }

        .section-heading {
            font-size: 17px;
            font-weight: 700;
            margin-bottom: 18px;
        }

        .action-card {
            height: 100%;
            display: block;
            padding: 24px;
            background: #141d30;
            border: 1px solid #26344d;
            border-radius: 15px;
            text-decoration: none;
            color: white;
            transition: 0.2s ease;
        }

        .action-card:hover {
            transform: translateY(-4px);
            border-color: #3b82f6;
            background: #192740;
            color: white;
        }

        .action-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #1e3a6b;
            color: #60a5fa;
            border-radius: 12px;
            font-size: 23px;
            margin-bottom: 20px;
        }

        .action-card h5 {
            font-size: 15px;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .action-card p {
            color: #94a3b8;
            font-size: 12px;
            margin-bottom: 15px;
            line-height: 1.6;
        }

        .card-arrow {
            color: #60a5fa;
            font-size: 13px;
            font-weight: 600;
        }

        .logout-link {
            position: absolute;
            bottom: 25px;
            left: 18px;
            right: 18px;
            color: #f87171;
            text-decoration: none;
            padding: 13px 14px;
            border-radius: 9px;
            font-size: 14px;
        }

        .logout-link:hover {
            background: #3b1d2a;
            color: #fca5a5;
        }

        .footer {
            color: #64748b;
            font-size: 11px;
            margin-top: 55px;
            border-top: 1px solid #26344d;
            padding-top: 20px;
        }

        @media (max-width: 768px) {
            .sidebar {
                position: relative;
                width: 100%;
                min-height: auto;
                padding: 18px;
            }

            .brand {
                margin-bottom: 18px;
            }

            .logout-link {
                position: static;
                display: block;
                margin-top: 12px;
            }

            .main-content {
                margin-left: 0;
                padding: 25px 18px;
            }

            .topbar {
                margin-bottom: 30px;
            }

            .page-title {
                font-size: 21px;
            }

            .welcome-card {
                padding: 23px;
            }
        }
    </style>
</head>

<body>

    <!-- Sidebar -->
    <aside class="sidebar">

        <div class="brand">
            EMPLOYEE<span>.</span>
        </div>

        <div class="nav-label">MAIN MENU</div>

        <a href="adminDashboard.jsp"
           class="nav-link-custom active">
            ◈ &nbsp; Dashboard
        </a>

        <a href="addEmployee.jsp"
           class="nav-link-custom">
            ＋ &nbsp; Add Employee
        </a>

        <a href="viewEmployees.jsp"
           class="nav-link-custom">
            ▤ &nbsp; View Employees
        </a>

        <a href="LogoutServlet" class="logout-link">
            ↪ &nbsp; Logout
        </a>

    </aside>

    <!-- Main Content -->
    <main class="main-content">

        <div class="topbar">

            <div>
                <h1 class="page-title">Dashboard Overview</h1>
                <p class="page-subtitle">
                    Manage your employees and organization.
                </p>
            </div>

            <div class="admin-profile">

                <div class="avatar">A</div>

                <div>
                    <div class="profile-name">Administrator</div>
                    <div class="profile-role">System Admin</div>
                </div>

            </div>

        </div>

        <!-- Welcome Section -->
        <section class="welcome-card">

            <h2>Welcome back, Admin 👋</h2>

            <p>
                Manage employee records, add new team members
                and keep your organization organized.
            </p>

        </section>

        <!-- Quick Actions -->
        <section>

            <h3 class="section-heading">Quick Actions</h3>

            <div class="row g-4">

                <div class="col-md-6 col-xl-4">

                    <a href="addEmployee.jsp" class="action-card">

                        <div class="action-icon">＋</div>

                        <h5>Add New Employee</h5>

                        <p>
                            Register a new employee and create
                            their account in the system.
                        </p>

                        <span class="card-arrow">
                            Add employee →
                        </span>

                    </a>

                </div>

                <div class="col-md-6 col-xl-4">

                    <a href="viewEmployees.jsp" class="action-card">

                        <div class="action-icon">▤</div>

                        <h5>Manage Employees</h5>

                        <p>
                            View employee records, update details
                            and manage existing employees.
                        </p>

                        <span class="card-arrow">
                            View employees →
                        </span>

                    </a>

                </div>

            </div>

        </section>

        <footer class="footer">
            © 2026 Employee Management System. All rights reserved.
        </footer>

    </main>

</body>
</html>
