<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome | CodeVerse</title>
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
            padding: 3rem 2.5rem;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
            text-align: center;
        }

        .logo {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 2.5rem;
        }
        .logo-box {
            width: 42px; height: 42px;
            background: #4B49AC;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            color: #fff; font-size: 20px;
        }
        .logo-name {
            font-size: 1.4rem;
            font-weight: 700;
            color: #1a1a2e;
        }
        .logo-name span { color: #4B49AC; }

        h1 {
            font-size: 1.6rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 0.5rem;
        }
        .subtitle {
            color: #6b7280;
            font-size: 0.95rem;
            margin-bottom: 2.5rem;
        }

        .btn {
            display: block;
            width: 100%;
            padding: 13px;
            border-radius: 12px;
            font-size: 0.95rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s;
            margin-bottom: 12px;
            border: none;
            cursor: pointer;
        }
        .btn:last-child { margin-bottom: 0; }

        .btn-primary {
            background: #4B49AC;
            color: #fff;
        }
        .btn-primary:hover { background: #3836a0; transform: translateY(-1px); }

        .btn-secondary {
            background: #f0efff;
            color: #4B49AC;
        }
        .btn-secondary:hover { background: #e4e3ff; transform: translateY(-1px); }

        .footer {
            margin-top: 2rem;
            color: #9ca3af;
            font-size: 0.8rem;
        }
    </style>
</head>
<body>
<div class="card">
    <div class="logo">
        <div class="logo-box">⚡</div>
        <div class="logo-name">Code<span>Verse</span></div>
    </div>

    <h1>Hackathon Platform</h1>
    <p class="subtitle">Compete, collaborate, and build amazing projects with developers worldwide.</p>

    <a href="signup" class="btn btn-primary">Create Account</a>
    <a href="login"  class="btn btn-secondary">Login</a>

    <p class="footer">© 2026 CodeVerse. All rights reserved.</p>
</div>
</body>
</html>
