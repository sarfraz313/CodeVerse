<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | CodeVerse</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Inter', sans-serif;
            background: #f5f5f7;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem;
        }

        .card {
            background: #fff;
            border-radius: 20px;
            padding: 2.5rem;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 2rem;
        }
        .logo-box {
            width: 38px; height: 38px;
            background: #4B49AC;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            color: #fff; font-size: 18px;
        }
        .logo-name { font-size: 1.2rem; font-weight: 700; color: #1a1a2e; }
        .logo-name span { color: #4B49AC; }

        h2 { font-size: 1.4rem; font-weight: 700; color: #1a1a2e; margin-bottom: 0.3rem; }
        .sub { color: #6b7280; font-size: 0.88rem; margin-bottom: 1.8rem; }

        .error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            padding: 10px 14px;
            border-radius: 10px;
            font-size: 0.85rem;
            margin-bottom: 1.2rem;
        }

        .form-group { margin-bottom: 1.1rem; }
        label { display: block; font-size: 0.82rem; font-weight: 600; color: #374151; margin-bottom: 6px; }
        input {
            width: 100%;
            padding: 11px 14px;
            border: 1.5px solid #e5e7eb;
            border-radius: 10px;
            font-size: 0.92rem;
            font-family: 'Inter', sans-serif;
            color: #1a1a2e;
            outline: none;
            transition: border-color 0.2s;
        }
        input:focus { border-color: #4B49AC; }
        input::placeholder { color: #9ca3af; }

        .forgot {
            display: block;
            text-align: right;
            font-size: 0.8rem;
            color: #4B49AC;
            text-decoration: none;
            margin-top: 5px;
        }

        .btn-submit {
            width: 100%;
            padding: 13px;
            background: #4B49AC;
            color: #fff;
            border: none;
            border-radius: 12px;
            font-size: 0.95rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 1.5rem;
            transition: background 0.2s, transform 0.2s;
        }
        .btn-submit:hover { background: #3836a0; transform: translateY(-1px); }

        .bottom {
            text-align: center;
            margin-top: 1.5rem;
            font-size: 0.85rem;
            color: #6b7280;
        }
        .bottom a { color: #4B49AC; text-decoration: none; font-weight: 500; }
    </style>
</head>
<body>
<div class="card">
    <div class="logo">
        <div class="logo-box">⚡</div>
        <div class="logo-name">Code<span>Verse</span></div>
    </div>

    <h2>Welcome back</h2>
    <p class="sub">Sign in to your account</p>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="loginUser" method="post">
        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" placeholder="name@example.com" required/>
        </div>
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required/>
            <a href="ForgotPassword" class="forgot">Forgot password?</a>
        </div>
        <button type="submit" class="btn-submit">Sign In</button>
    </form>

    <div class="bottom">
        Don't have an account? <a href="signup">Sign up</a>
    </div>
</div>
</body>
</html>
