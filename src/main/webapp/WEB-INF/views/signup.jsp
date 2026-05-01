<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up | CodeVerse</title>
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
            padding: 2rem 1.5rem;
        }

        .card {
            background: #fff;
            border-radius: 20px;
            padding: 2.5rem;
            width: 100%;
            max-width: 500px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }

        .logo { display: flex; align-items: center; gap: 10px; margin-bottom: 2rem; }
        .logo-box {
            width: 38px; height: 38px; background: #4B49AC;
            border-radius: 10px; display: flex; align-items: center;
            justify-content: center; color: #fff; font-size: 18px;
        }
        .logo-name { font-size: 1.2rem; font-weight: 700; color: #1a1a2e; }
        .logo-name span { color: #4B49AC; }

        h2 { font-size: 1.4rem; font-weight: 700; color: #1a1a2e; margin-bottom: 0.3rem; }
        .sub { color: #6b7280; font-size: 0.88rem; margin-bottom: 1.8rem; }

        .error {
            background: #fef2f2; border: 1px solid #fecaca;
            color: #dc2626; padding: 10px 14px; border-radius: 10px;
            font-size: 0.85rem; margin-bottom: 1.2rem;
        }

        .row { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
        .row-3 { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 12px; }

        .form-group { margin-bottom: 1rem; }
        label {
            display: block; font-size: 0.82rem; font-weight: 600;
            color: #374151; margin-bottom: 6px;
        }

        input, select {
            width: 100%; padding: 11px 14px;
            border: 1.5px solid #e5e7eb; border-radius: 10px;
            font-size: 0.92rem; font-family: 'Inter', sans-serif;
            color: #1a1a2e; outline: none; transition: border-color 0.2s;
            appearance: none; background: #fff;
        }
        input:focus, select:focus { border-color: #4B49AC; }
        input::placeholder { color: #9ca3af; }

        .section-title {
            font-size: 0.75rem; font-weight: 600; text-transform: uppercase;
            letter-spacing: 1px; color: #4B49AC;
            margin: 1.4rem 0 1rem; padding-bottom: 8px;
            border-bottom: 1px solid #f0efff;
        }

        .btn-submit {
            width: 100%; padding: 13px; background: #4B49AC;
            color: #fff; border: none; border-radius: 12px;
            font-size: 0.95rem; font-weight: 600; cursor: pointer;
            margin-top: 1.5rem; transition: background 0.2s, transform 0.2s;
        }
        .btn-submit:hover { background: #3836a0; transform: translateY(-1px); }

        .bottom {
            text-align: center; margin-top: 1.5rem;
            font-size: 0.85rem; color: #6b7280;
        }
        .bottom a { color: #4B49AC; text-decoration: none; font-weight: 500; }

        @media (max-width: 500px) {
            .row, .row-3 { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
<div class="card">
    <div class="logo">
        <div class="logo-box">⚡</div>
        <div class="logo-name">Code<span>Verse</span></div>
    </div>

    <h2>Create account</h2>
    <p class="sub">Join CodeVerse and start competing</p>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <form action="register" method="post">

        <%-- ===== PERSONAL INFO ===== --%>
        <div class="section-title">Personal Info</div>

        <div class="row">
            <div class="form-group">
                <label>First Name <span style="color:#dc2626">*</span></label>
                <input type="text" name="firstName" placeholder="John" required/>
            </div>
            <div class="form-group">
                <label>Last Name <span style="color:#dc2626">*</span></label>
                <input type="text" name="lastName" placeholder="Doe" required/>
            </div>
        </div>

        <div class="form-group">
            <label>Email Address <span style="color:#dc2626">*</span></label>
            <input type="email" name="email" placeholder="name@example.com" required/>
        </div>

        <div class="row">
            <div class="form-group">
                <label>Gender</label>
                <select name="gender">
                    <option value="">Select</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            <div class="form-group">
                <label>Birth Year</label>
                <input type="number" name="birthYear" placeholder="2000" min="1950" max="2010"/>
            </div>
        </div>

        <div class="form-group">
            <label>Contact Number</label>
            <input type="text" name="contactNum" placeholder="+91 XXXXX XXXXX"/>
        </div>

        <%-- ===== LOCATION ===== --%>
        <div class="section-title">Location</div>

        <div class="row-3">
            <div class="form-group">
                <label>City</label>
                <input type="text" name="city" placeholder="Ahmedabad"/>
            </div>
            <div class="form-group">
                <label>State</label>
                <input type="text" name="state" placeholder="Gujarat"/>
            </div>
            <div class="form-group">
                <label>Country</label>
                <input type="text" name="country" placeholder="India"/>
            </div>
        </div>

        <%-- ===== EDUCATION ===== --%>
        <div class="section-title">Education</div>

        <div class="row">
            <div class="form-group">
                <label>Qualification</label>
                <select name="qualification">
                    <option value="">Select</option>
                    <option value="B.tech">B.tech</option>
                    <option value="Diploma">Diploma</option>
                    <option value="B.sc">B.sc</option>
                    <option value="M.sc">M.sc</option>
                    <option value="BCA">BCA</option>
                    <option value="MCA">MCA</option>
                    <option value="PhD">PhD</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            <div class="form-group">
                <label>User Type</label>
                <select name="userTypeId">
                    <option value="">Select</option>
                    <c:forEach items="${allUserType}" var="ut">
                        <option value="${ut.userTypeId}">${ut.userType}</option>
                    </c:forEach>
                </select>
            </div>
        </div>

        <%-- ===== SECURITY ===== --%>
        <div class="section-title">Security</div>

        <div class="form-group">
            <label>Password <span style="color:#dc2626">*</span></label>
            <input type="password" name="password" placeholder="Min. 8 characters" required/>
        </div>

        <button type="submit" class="btn-submit">Create Account</button>
    </form>

    <div class="bottom">
        Already have an account? <a href="login">Sign in</a>
    </div>
</div>
</body>
</html>
