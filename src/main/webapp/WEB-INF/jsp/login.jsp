<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 学生成绩管理系统</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Noto+Sans+SC:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

        :root {
            --charcoal: #1a1a2e;
            --deep-navy: #16213e;
            --midnight: #0f3460;
            --gold: #e2b04a;
            --gold-light: #f0d078;
            --gold-dim: rgba(226, 176, 74, 0.15);
            --cream: #f5f0e8;
            --warm-white: #faf8f5;
            --text-muted: rgba(245, 240, 232, 0.5);
            --border-subtle: rgba(226, 176, 74, 0.12);
        }

        body {
            font-family: 'Noto Sans SC', sans-serif;
            background: var(--charcoal);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        /* Grain texture overlay */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.03'/%3E%3C/svg%3E");
            pointer-events: none;
            z-index: 1;
        }

        /* Geometric background elements */
        .bg-circle {
            position: fixed;
            border-radius: 50%;
            border: 1px solid var(--border-subtle);
            pointer-events: none;
        }
        .bg-circle:nth-child(1) { width: 600px; height: 600px; top: -200px; right: -150px; }
        .bg-circle:nth-child(2) { width: 400px; height: 400px; bottom: -100px; left: -100px; }
        .bg-circle:nth-child(3) { width: 200px; height: 200px; top: 40%; left: 10%; border-color: rgba(226, 176, 74, 0.08); }

        /* Diagonal accent line */
        .bg-line {
            position: fixed;
            width: 1px;
            height: 120vh;
            background: linear-gradient(to bottom, transparent, var(--border-subtle), transparent);
            transform: rotate(25deg);
            pointer-events: none;
        }
        .bg-line:nth-child(4) { left: 25%; }
        .bg-line:nth-child(5) { right: 30%; opacity: 0.5; }

        .login-container {
            position: relative;
            z-index: 2;
            width: 420px;
            animation: fadeInUp 0.8s ease-out;
        }

        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Brand header */
        .brand {
            text-align: center;
            margin-bottom: 48px;
        }

        .brand-icon {
            width: 48px;
            height: 48px;
            margin: 0 auto 20px;
            border: 2px solid var(--gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Playfair Display', serif;
            font-size: 20px;
            font-weight: 700;
            color: var(--gold);
            letter-spacing: -1px;
        }

        .brand h1 {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            font-weight: 600;
            color: var(--cream);
            letter-spacing: 2px;
            margin-bottom: 8px;
        }

        .brand p {
            font-size: 13px;
            color: var(--text-muted);
            letter-spacing: 4px;
            text-transform: uppercase;
            font-weight: 300;
        }

        /* Login card */
        .login-card {
            background: linear-gradient(145deg, rgba(22, 33, 62, 0.9), rgba(26, 26, 46, 0.95));
            border: 1px solid var(--border-subtle);
            border-radius: 16px;
            padding: 40px 36px;
            backdrop-filter: blur(20px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-group label {
            display: block;
            font-size: 11px;
            font-weight: 500;
            color: var(--text-muted);
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 18px;
            background: rgba(0, 0, 0, 0.25);
            border: 1px solid rgba(226, 176, 74, 0.1);
            border-radius: 8px;
            color: var(--cream);
            font-family: 'Noto Sans SC', sans-serif;
            font-size: 15px;
            font-weight: 300;
            transition: all 0.3s ease;
            outline: none;
        }

        .form-group input::placeholder {
            color: rgba(245, 240, 232, 0.2);
        }

        .form-group input:focus {
            border-color: var(--gold);
            box-shadow: 0 0 0 3px var(--gold-dim), inset 0 0 20px rgba(226, 176, 74, 0.03);
        }

        .login-btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            border: none;
            border-radius: 8px;
            color: var(--charcoal);
            font-family: 'Noto Sans SC', sans-serif;
            font-size: 15px;
            font-weight: 600;
            letter-spacing: 1px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 8px;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(226, 176, 74, 0.3);
        }

        .login-btn:active {
            transform: translateY(0);
        }

        /* Error message */
        .error-msg {
            background: rgba(220, 53, 69, 0.1);
            border: 1px solid rgba(220, 53, 69, 0.25);
            color: #ff6b7a;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            text-align: center;
            animation: shake 0.4s ease;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-8px); }
            75% { transform: translateX(8px); }
        }

        /* Footer hint */
        .footer-hint {
            text-align: center;
            margin-top: 32px;
            font-size: 12px;
            color: var(--text-muted);
            letter-spacing: 1px;
        }

        .footer-hint span {
            color: var(--gold);
            font-weight: 500;
        }
    </style>
</head>
<body>
    <div class="bg-circle"></div>
    <div class="bg-circle"></div>
    <div class="bg-circle"></div>
    <div class="bg-line"></div>
    <div class="bg-line"></div>

    <div class="login-container">
        <div class="brand">
            <div class="brand-icon">SG</div>
            <h1>学生成绩管理系统</h1>
            <p>Student Grade Management</p>
        </div>

        <div class="login-card">
            <c:if test="${param.error == '1'}">
                <div class="error-msg">用户名或密码错误，请重试</div>
            </c:if>

            <form action="/login" method="post">
                <div class="form-group">
                    <label>用户名</label>
                    <input type="text" name="username" placeholder="请输入用户名" required>
                </div>
                <div class="form-group">
                    <label>密码</label>
                    <input type="password" name="password" placeholder="请输入密码" required>
                </div>
                <button type="submit" class="login-btn">登录系统</button>
            </form>
        </div>

        <div class="footer-hint">
            默认账号 <span>admin</span> / <span>123456</span>
        </div>
    </div>
</body>
</html>
