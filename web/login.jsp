
<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | Employee Management System</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Google Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            margin: 0;
            font-family: 'Inter', sans-serif;
            background:
                radial-gradient(circle at 15% 20%, #172554 0%, transparent 35%),
                radial-gradient(circle at 85% 80%, #172554 0%, transparent 35%),
                #090e1a;
            color: #ffffff;
        }

        .login-wrapper {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
        }

        .login-card {
            width: 100%;
            max-width: 440px;
            padding: 42px;
            background: rgba(20, 29, 48, 0.95);
            border: 1px solid #26344d;
            border-radius: 20px;
            box-shadow: 0 25px 70px rgba(0, 0, 0, 0.45);
        }

        .brand-icon {
            width: 58px;
            height: 58px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 22px;
            border-radius: 16px;
            background: #2563eb;
            font-size: 27px;
        }

        .brand-title {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -1px;
        }

        .brand-subtitle {
            color: #94a3b8;
            font-size: 13px;
        }

        .form-label {
            color: #dbeafe;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-control,
        .form-select {
            min-height: 49px;
            background-color: #0f172a;
            border: 1px solid #334155;
            border-radius: 10px;
            color: #ffffff;
            font-size: 14px;
        }

        .form-control::placeholder {
            color: #64748b;
        }

        .form-control:focus,
        .form-select:focus {
            background-color: #0f172a;
            color: white;
            border-color: #3b82f6;
            box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.15);
        }

        .form-select option {
            background: #0f172a;
            color: white;
        }

        .login-btn {
            min-height: 49px;
            border: none;
            border-radius: 10px;
            background: #2563eb;
            color: white;
            font-size: 14px;
            font-weight: 700;
            transition: 0.2s ease;
        }

        .login-btn:hover {
            background: #1d4ed8;
            transform: translateY(-2px);
        }

        .footer-text {
            color: #64748b;
            font-size: 12px;
            text-align: center;
        }

        .security-text {
            color: #94a3b8;
            font-size: 12px;
            text-align: center;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 30px 23px;
            }

            .brand-title {
                font-size: 22px;
            }
        }
    </style>
</head>

<body>

<div class="login-wrapper">

    <div class="login-card">

        <div class="text-center mb-4">

            <div class="brand-icon">
                <span>✦</span>
            </div>

            <h1 class="brand-title mb-2">
                Employee Portal
            </h1>

            <p class="brand-subtitle">
                Employee Management System
            </p>

        </div>

        <div class="mb-4">
            <h5 class="fw-bold mb-1">Welcome back</h5>
            <p class="text-secondary small mb-0">
                Sign in to access your account.
            </p>
        </div>

        <form action="LoginServlet" method="post">

            <div class="mb-3">

                <label class="form-label" for="username">
                    Username
                </label>

                <input
                    type="text"
                    class="form-control"
                    id="username"
                    name="username"
                    placeholder="Enter your username"
                    autocomplete="username"
                    required>

            </div>

            <div class="mb-3">

                <label class="form-label" for="password">
                    Password
                </label>

                <input
                    type="password"
                    class="form-control"
                    id="password"
                    name="password"
                    placeholder="Enter your password"
                    autocomplete="current-password"
                    required>

            </div>

            <div class="mb-4">

                <label class="form-label" for="role">
                    Login as
                </label>

                <select
                    class="form-select"
                    id="role"
                    name="role"
                    required>

                    <option value="admin">Administrator</option>
                    <option value="employee">Employee</option>

                </select>

            </div>

            <button type="submit"
                    class="btn login-btn w-100">

                Sign In &rarr;

            </button>

        </form>

        <hr class="border-secondary my-4">

        <p class="security-text mb-2">
            Secure Employee Management Portal
        </p>

        <p class="footer-text mb-0">
            &copy; 2026 Employee Management System
        </p>

    </div>

</div>

</body>
</html>
