
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%@ page import="util.DBConnection" %>

<%!
    // Escape database values before displaying them in HTML.
    public String escapeHTML(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
    }
%>

<%
    if (session.getAttribute("user") == null ||
        !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    int pageSize = 5;
    int pageNumber = 1;
    int totalEmployees = 0;
    int totalPages = 0;

    String sort = request.getParameter("sort");

    // Whitelist allowed sorting columns.
    String sortColumn = "emp_id";

    if ("name".equals(sort)) {
        sortColumn = "name";
    } else if ("department".equals(sort)) {
        sortColumn = "department";
    } else if ("salary".equals(sort)) {
        sortColumn = "salary";
    } else {
        sort = "id";
    }

    try {
        pageNumber = Integer.parseInt(request.getParameter("page"));
    } catch (Exception e) {
        pageNumber = 1;
    }

    if (pageNumber < 1) {
        pageNumber = 1;
    }

    Connection con = null;
    PreparedStatement countStmt = null;
    PreparedStatement pst = null;
    ResultSet countRs = null;
    ResultSet rs = null;

    String errorMessage = null;

    try {
        con = DBConnection.getConnection();

        if (con == null) {
            throw new SQLException("Database connection unavailable");
        }

        // Get total employee count.
        countStmt = con.prepareStatement(
            "SELECT COUNT(*) FROM employees"
        );

        countRs = countStmt.executeQuery();

        if (countRs.next()) {
            totalEmployees = countRs.getInt(1);
        }

        totalPages = (int) Math.ceil(
            (double) totalEmployees / pageSize
        );

        if (totalPages > 0 && pageNumber > totalPages) {
            pageNumber = totalPages;
        }

        if (totalPages == 0) {
            pageNumber = 1;
        }

        int start = (pageNumber - 1) * pageSize;

        // sortColumn comes only from the whitelist above.
        String query = "SELECT * FROM employees ORDER BY "
                     + sortColumn
                     + " LIMIT ? OFFSET ?";

        pst = con.prepareStatement(query);
        pst.setInt(1, pageSize);
        pst.setInt(2, start);

        rs = pst.executeQuery();

    } catch (Exception e) {
        errorMessage = "Unable to load employee records. Please try again.";
        application.log("Error loading employee records", e);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Manage Employees | Employee Management System</title>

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
            transition: 0.2s;
        }

        .nav-link-custom:hover,
        .nav-link-custom.active {
            background: #1e3a6b;
            color: white;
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

        .main-content {
            margin-left: 250px;
            padding: 35px 40px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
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

        .content-card {
            background: #141d30;
            border: 1px solid #26344d;
            border-radius: 16px;
            padding: 25px;
        }

        .employee-count {
            background: #1e3a6b;
            color: #93c5fd;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .form-select {
            background-color: #0f172a;
            color: #e2e8f0;
            border: 1px solid #334155;
            font-size: 13px;
        }

        .form-select:focus {
            background-color: #0f172a;
            color: white;
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15);
        }

        .table-responsive {
            margin-top: 22px;
        }

        .table {
            --bs-table-bg: transparent;
            --bs-table-color: #cbd5e1;
            --bs-table-border-color: #26344d;
            margin-bottom: 0;
            white-space: nowrap;
            vertical-align: middle;
        }

        .table thead th {
            background: #1b2940;
            color: #94a3b8;
            border-bottom: 1px solid #334155;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            padding: 16px 12px;
        }

        .table tbody td {
            padding: 16px 12px;
            font-size: 13px;
        }

        .table tbody tr:hover td {
            background: #192740;
        }

        .employee-id {
            color: #60a5fa;
            font-weight: 700;
        }

        .department-badge {
            background: #1e293b;
            color: #93c5fd;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 11px;
        }

        .salary {
            color: #4ade80;
            font-weight: 600;
        }

        .action-btn {
            display: inline-block;
            padding: 7px 10px;
            border-radius: 7px;
            text-decoration: none;
            font-size: 11px;
            font-weight: 600;
            margin: 2px;
        }

        .edit-btn {
            background: #1e3a6b;
            color: #93c5fd;
        }

        .edit-btn:hover {
            background: #2563eb;
            color: white;
        }

        .delete-btn {
            background: #3b1d2a;
            color: #fca5a5;
        }

        .delete-btn:hover {
            background: #991b1b;
            color: white;
        }

        .payslip-btn {
            background: #143c32;
            color: #86efac;
        }

        .payslip-btn:hover {
            background: #166534;
            color: white;
        }

        .empty-state {
            padding: 55px 15px;
            text-align: center;
            color: #94a3b8;
        }

        .pagination {
            gap: 6px;
        }

        .pagination .page-link {
            background: #0f172a;
            border: 1px solid #334155;
            color: #cbd5e1;
            border-radius: 7px;
            font-size: 12px;
        }

        .pagination .page-link:hover {
            background: #1e3a6b;
            color: white;
        }

        .pagination .active .page-link {
            background: #2563eb;
            border-color: #2563eb;
            color: white;
        }

        .pagination .disabled .page-link {
            color: #475569;
            background: #111827;
        }

        .footer {
            color: #64748b;
            font-size: 11px;
            margin-top: 40px;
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
                padding: 25px 15px;
            }

            .topbar {
                margin-bottom: 25px;
            }

            .page-title {
                font-size: 21px;
            }

            .content-card {
                padding: 17px;
            }
        }
    </style>

</head>

<body>

    <aside class="sidebar">

        <div class="brand">
            EMPLOYEE<span>.</span>
        </div>

        <div class="nav-label">MAIN MENU</div>

        <a href="adminDashboard.jsp" class="nav-link-custom">
            ◈ &nbsp; Dashboard
        </a>

        <a href="addEmployee.jsp" class="nav-link-custom">
            ＋ &nbsp; Add Employee
        </a>

        <a href="viewEmployees.jsp" class="nav-link-custom active">
            ▤ &nbsp; View Employees
        </a>

        <a href="LogoutServlet" class="logout-link">
            ↪ &nbsp; Logout
        </a>

    </aside>

    <main class="main-content">

        <div class="topbar">

            <div>
                <h1 class="page-title">Employee Management</h1>

                <p class="page-subtitle">
                    View, edit and manage employee records.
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

        <div class="content-card">

            <div class="d-flex flex-wrap justify-content-between
                        align-items-center gap-3">

                <div>
                    <h5 class="fw-bold mb-2">All Employees</h5>

                    <span class="employee-count">
                        <%= totalEmployees %> Employees
                    </span>
                </div>

                <div class="d-flex flex-wrap gap-2 align-items-center">

                    <form action="viewEmployees.jsp" method="get">

                        <select name="sort"
                                class="form-select"
                                onchange="this.form.submit()">

                            <option value="id"
                                <%= "id".equals(sort) ? "selected" : "" %>>
                                Default Order
                            </option>

                            <option value="name"
                                <%= "name".equals(sort) ? "selected" : "" %>>
                                Sort by Name
                            </option>

                            <option value="department"
                                <%= "department".equals(sort) ? "selected" : "" %>>
                                Sort by Department
                            </option>

                            <option value="salary"
                                <%= "salary".equals(sort) ? "selected" : "" %>>
                                Sort by Salary
                            </option>

                        </select>

                    </form>

                    <a href="addEmployee.jsp"
                       class="btn btn-primary btn-sm px-3">
                        + Add Employee
                    </a>

                </div>

            </div>

            <% if (errorMessage != null) { %>

                <div class="alert alert-danger mt-4">
                    <%= errorMessage %>
                </div>

            <% } else if (totalEmployees == 0) { %>

                <div class="empty-state">
                    <h5>No employees found</h5>

                    <p class="small">
                        Start by adding your first employee.
                    </p>

                    <a href="addEmployee.jsp"
                       class="btn btn-primary btn-sm">
                        Add Employee
                    </a>
                </div>

            <% } else { %>

                <div class="table-responsive">

                    <table class="table">

                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Employee</th>
                                <th>Email</th>
                                <th>Department</th>
                                <th>Salary</th>
                                <th>Actions</th>
                            </tr>
                        </thead>

                        <tbody>

                        <%
                            NumberFormat currency =
                                NumberFormat.getCurrencyInstance(
                                    new Locale("en", "IN")
                                );

                            while (rs.next()) {

                                int empId = rs.getInt("emp_id");
                                String name = rs.getString("name");
                                String email = rs.getString("email");
                                String department = rs.getString("department");
                                double salary = rs.getDouble("salary");
                        %>

                            <tr>

                                <td class="employee-id">
                                    #<%= empId %>
                                </td>

                                <td class="fw-semibold">
                                    <%= escapeHTML(name) %>
                                </td>

                                <td>
                                    <%= escapeHTML(email) %>
                                </td>

                                <td>
                                    <span class="department-badge">
                                        <%= escapeHTML(department) %>
                                    </span>
                                </td>

                                <td class="salary">
                                    <%= currency.format(salary) %>
                                </td>

                                <td>

                                    <a href="editEmployee.jsp?id=<%= empId %>"
                                       class="action-btn edit-btn">
                                        Edit
                                    </a>

                                    <a href="DeleteEmployeeServlet?id=<%= empId %>"
                                       class="action-btn delete-btn"
                                       onclick="return confirm('Are you sure you want to delete this employee?');">
                                        Delete
                                    </a>

                                    <a href="payslip.jsp?id=<%= empId %>"
                                       class="action-btn payslip-btn">
                                        Payslip
                                    </a>

                                </td>

                            </tr>

                        <%
                            }
                        %>

                        </tbody>

                    </table>

                </div>

                <!-- Pagination -->

                <div class="d-flex flex-wrap justify-content-between
                            align-items-center mt-4 gap-3">

                    <small class="text-secondary">

                        Page <%= pageNumber %> of <%= totalPages %>

                    </small>

                    <nav>

                        <ul class="pagination mb-0">

                            <li class="page-item <%= pageNumber <= 1 ? "disabled" : "" %>">

                                <a class="page-link"
                                   href="viewEmployees.jsp?page=<%= pageNumber - 1 %>&sort=<%= sort %>">
                                    Previous
                                </a>

                            </li>

                            <% for (int i = 1; i <= totalPages; i++) { %>

                                <li class="page-item <%= pageNumber == i ? "active" : "" %>">

                                    <a class="page-link"
                                       href="viewEmployees.jsp?page=<%= i %>&sort=<%= sort %>">
                                        <%= i %>
                                    </a>

                                </li>

                            <% } %>

                            <li class="page-item <%= pageNumber >= totalPages ? "disabled" : "" %>">

                                <a class="page-link"
                                   href="viewEmployees.jsp?page=<%= pageNumber + 1 %>&sort=<%= sort %>">
                                    Next
                                </a>

                            </li>

                        </ul>

                    </nav>

                </div>

            <% } %>

        </div>

        <footer class="footer">
            © 2026 Employee Management System. All rights reserved.
        </footer>

    </main>

</body>
</html>

<%
    // Close database resources.
    try { if (rs != null) rs.close(); } catch (Exception e) {}
    try { if (pst != null) pst.close(); } catch (Exception e) {}
    try { if (countRs != null) countRs.close(); } catch (Exception e) {}
    try { if (countStmt != null) countStmt.close(); } catch (Exception e) {}
    try { if (con != null) con.close(); } catch (Exception e) {}
%>
