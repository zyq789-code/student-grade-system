<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>学生管理</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Noto+Sans+SC:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

        :root {
            --charcoal: #1a1a2e;
            --deep-navy: #16213e;
            --midnight: #0f3460;
            --surface: #1e2a45;
            --surface-hover: #243352;
            --gold: #e2b04a;
            --gold-light: #f0d078;
            --gold-dim: rgba(226, 176, 74, 0.15);
            --cream: #f5f0e8;
            --warm-white: #faf8f5;
            --text-primary: #e8e2d9;
            --text-secondary: rgba(245, 240, 232, 0.6);
            --text-muted: rgba(245, 240, 232, 0.35);
            --border: rgba(226, 176, 74, 0.08);
            --border-hover: rgba(226, 176, 74, 0.2);
            --success: #4ade80;
            --danger: #f87171;
            --warning: #fbbf24;
        }

        body {
            font-family: 'Noto Sans SC', sans-serif;
            background: var(--charcoal);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
        }

        /* Sidebar */
        .sidebar {
            width: 260px;
            background: linear-gradient(180deg, var(--deep-navy), var(--charcoal));
            border-right: 1px solid var(--border);
            display: flex;
            flex-direction: column;
            position: fixed;
            height: 100vh;
            z-index: 10;
        }

        .sidebar-brand {
            padding: 28px 24px;
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .sidebar-brand-icon {
            width: 36px;
            height: 36px;
            border: 2px solid var(--gold);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Playfair Display', serif;
            font-size: 14px;
            font-weight: 700;
            color: var(--gold);
            flex-shrink: 0;
        }

        .sidebar-brand-text h2 {
            font-family: 'Playfair Display', serif;
            font-size: 15px;
            font-weight: 600;
            color: var(--cream);
            letter-spacing: 1px;
        }

        .sidebar-brand-text p {
            font-size: 10px;
            color: var(--text-muted);
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-top: 2px;
        }

        .sidebar-nav {
            flex: 1;
            padding: 20px 16px;
        }

        .nav-section-title {
            font-size: 10px;
            font-weight: 600;
            color: var(--text-muted);
            letter-spacing: 3px;
            text-transform: uppercase;
            padding: 0 12px;
            margin-bottom: 12px;
            margin-top: 8px;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            border-radius: 10px;
            color: var(--text-secondary);
            text-decoration: none;
            font-size: 14px;
            font-weight: 400;
            transition: all 0.2s ease;
            margin-bottom: 4px;
        }

        .nav-item:hover {
            background: var(--surface-hover);
            color: var(--text-primary);
        }

        .nav-item.active {
            background: var(--gold-dim);
            color: var(--gold);
            font-weight: 500;
        }

        .nav-item .nav-icon {
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            opacity: 0.8;
        }

        .sidebar-footer {
            padding: 20px 24px;
            border-top: 1px solid var(--border);
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            background: var(--gold-dim);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--gold);
            font-weight: 600;
            font-size: 14px;
        }

        .user-name {
            font-size: 14px;
            font-weight: 500;
            color: var(--text-primary);
        }

        .user-role {
            font-size: 11px;
            color: var(--text-muted);
            letter-spacing: 1px;
        }

        .logout-btn {
            display: block;
            width: 100%;
            padding: 10px;
            background: rgba(248, 113, 113, 0.08);
            border: 1px solid rgba(248, 113, 113, 0.15);
            border-radius: 8px;
            color: var(--danger);
            font-family: 'Noto Sans SC', sans-serif;
            font-size: 13px;
            text-align: center;
            text-decoration: none;
            transition: all 0.2s ease;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: rgba(248, 113, 113, 0.15);
        }

        /* Main content */
        .main {
            flex: 1;
            margin-left: 260px;
            padding: 32px 40px;
            min-height: 100vh;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-bottom: 32px;
        }

        .page-title {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            font-weight: 600;
            color: var(--cream);
            letter-spacing: 1px;
        }

        .page-subtitle {
            font-size: 13px;
            color: var(--text-muted);
            margin-top: 6px;
            letter-spacing: 1px;
        }

        .header-actions {
            display: flex;
            gap: 12px;
        }

        /* Buttons */
        .btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 20px;
            border-radius: 8px;
            font-family: 'Noto Sans SC', sans-serif;
            font-size: 13px;
            font-weight: 500;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s ease;
            border: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, var(--gold), var(--gold-light));
            color: var(--charcoal);
        }

        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(226, 176, 74, 0.25);
        }

        .btn-ghost {
            background: transparent;
            border: 1px solid var(--border-hover);
            color: var(--text-secondary);
        }

        .btn-ghost:hover {
            background: var(--surface-hover);
            color: var(--text-primary);
        }

        /* Search bar */
        .search-bar {
            margin-bottom: 24px;
        }

        .search-bar form {
            display: flex;
            gap: 12px;
        }

        .search-input {
            flex: 1;
            max-width: 400px;
            padding: 12px 18px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: var(--text-primary);
            font-family: 'Noto Sans SC', sans-serif;
            font-size: 14px;
            outline: none;
            transition: all 0.3s ease;
        }

        .search-input:focus {
            border-color: var(--gold);
            box-shadow: 0 0 0 3px var(--gold-dim);
        }

        .search-input::placeholder {
            color: var(--text-muted);
        }

        /* Data table */
        .table-wrapper {
            background: linear-gradient(145deg, var(--surface), rgba(22, 33, 62, 0.8));
            border: 1px solid var(--border);
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead th {
            padding: 16px 20px;
            text-align: left;
            font-size: 11px;
            font-weight: 600;
            color: var(--text-muted);
            letter-spacing: 2px;
            text-transform: uppercase;
            background: rgba(0, 0, 0, 0.15);
            border-bottom: 1px solid var(--border);
        }

        tbody tr {
            transition: background 0.15s ease;
        }

        tbody tr:hover {
            background: var(--gold-dim);
        }

        tbody td {
            padding: 14px 20px;
            font-size: 14px;
            color: var(--text-primary);
            border-bottom: 1px solid var(--border);
            font-weight: 300;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .student-no {
            color: var(--gold);
            font-weight: 500;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        .gender-badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }

        .gender-m {
            background: rgba(96, 165, 250, 0.12);
            color: #93bbfd;
        }

        .gender-f {
            background: rgba(244, 114, 182, 0.12);
            color: #f9a8d4;
        }

        .action-btns {
            display: flex;
            gap: 8px;
        }

        .action-btn {
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 500;
            text-decoration: none;
            transition: all 0.2s ease;
            border: none;
            cursor: pointer;
        }

        .action-edit {
            background: rgba(251, 191, 36, 0.1);
            color: var(--warning);
            border: 1px solid rgba(251, 191, 36, 0.15);
        }

        .action-edit:hover {
            background: rgba(251, 191, 36, 0.2);
        }

        .action-delete {
            background: rgba(248, 113, 113, 0.1);
            color: var(--danger);
            border: 1px solid rgba(248, 113, 113, 0.15);
        }

        .action-delete:hover {
            background: rgba(248, 113, 113, 0.2);
        }

        /* Pagination */
        .pagination-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            margin-top: 28px;
        }

        .page-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 38px;
            height: 38px;
            border-radius: 8px;
            background: var(--surface);
            border: 1px solid var(--border);
            color: var(--text-secondary);
            font-size: 13px;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .page-link:hover {
            background: var(--surface-hover);
            color: var(--text-primary);
            border-color: var(--border-hover);
        }

        .page-link.active {
            background: var(--gold);
            color: var(--charcoal);
            border-color: var(--gold);
            font-weight: 600;
        }

        .page-info {
            text-align: center;
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 16px;
            letter-spacing: 0.5px;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-muted);
        }

        .empty-state .empty-icon {
            font-size: 48px;
            margin-bottom: 16px;
            opacity: 0.3;
        }

        .empty-state p {
            font-size: 14px;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(12px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .table-wrapper {
            animation: fadeIn 0.5s ease-out 0.1s both;
        }

        .page-header {
            animation: fadeIn 0.5s ease-out both;
        }

        .search-bar {
            animation: fadeIn 0.5s ease-out 0.05s both;
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <nav class="sidebar">
        <div class="sidebar-brand">
            <div class="sidebar-brand-icon">SG</div>
            <div class="sidebar-brand-text">
                <h2>成绩管理</h2>
                <p>Management System</p>
            </div>
        </div>

        <div class="sidebar-nav">
            <div class="nav-section-title">业务管理</div>
            <a href="/student/list" class="nav-item active">
                <span class="nav-icon">&#9733;</span>
                学生管理
            </a>
            <a href="/course/list" class="nav-item">
                <span class="nav-icon">&#9776;</span>
                课程管理
            </a>
            <a href="/grade/list" class="nav-item">
                <span class="nav-icon">&#9998;</span>
                成绩管理
            </a>

            <div class="nav-section-title">数据</div>
            <a href="/statistics/dashboard" class="nav-item">
                <span class="nav-icon">&#9672;</span>
                统计报表
            </a>
        </div>

        <div class="sidebar-footer">
            <div class="user-info">
                <div class="user-avatar">${currentUser.realName.charAt(0)}</div>
                <div>
                    <div class="user-name">${currentUser.realName}</div>
                    <div class="user-role">${currentUser.role.roleName}</div>
                </div>
            </div>
            <a href="/logout" class="logout-btn">退出系统</a>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="main">
        <div class="page-header">
            <div>
                <h1 class="page-title">学生管理</h1>
                <p class="page-subtitle">共 ${pageInfo.total} 名学生</p>
            </div>
            <div class="header-actions">
                <a href="/student/add" class="btn btn-primary">
                    <span>+</span> 添加学生
                </a>
            </div>
        </div>

        <!-- Search -->
        <div class="search-bar">
            <form action="/student/search" method="get">
                <input type="text" name="keyword" class="search-input"
                       placeholder="按姓名或学号搜索..."
                       value="${keyword}">
                <button type="submit" class="btn btn-ghost">搜索</button>
            </form>
        </div>

        <!-- Table -->
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>学号</th>
                        <th>姓名</th>
                        <th>性别</th>
                        <th>班级</th>
                        <th>入学年份</th>
                        <th>手机号</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${pageInfo.list}" var="student">
                        <tr>
                            <td class="student-no">${student.studentNo}</td>
                            <td>${student.name}</td>
                            <td>
                                <span class="gender-badge ${student.gender == 'M' ? 'gender-m' : 'gender-f'}">
                                    ${student.gender == 'M' ? '男' : '女'}
                                </span>
                            </td>
                            <td>${student.className}</td>
                            <td>${student.enrollmentYear}</td>
                            <td>${student.phone}</td>
                            <td>
                                <div class="action-btns">
                                    <a href="/student/edit/${student.id}" class="action-btn action-edit">编辑</a>
                                    <a href="/student/delete/${student.id}" class="action-btn action-delete"
                                       onclick="return confirm('确定删除该学生？')">删除</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty pageInfo.list}">
                        <tr>
                            <td colspan="7">
                                <div class="empty-state">
                                    <div class="empty-icon">&#128203;</div>
                                    <p>暂无学生数据</p>
                                </div>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <!-- Pagination -->
        <div class="pagination-wrapper">
            <c:if test="${pageInfo.hasPreviousPage}">
                <a href="?pageNum=${pageInfo.prePage}" class="page-link">&laquo;</a>
            </c:if>
            <c:forEach begin="1" end="${pageInfo.pages}" var="i">
                <a href="?pageNum=${i}" class="page-link ${i == pageInfo.pageNum ? 'active' : ''}">${i}</a>
            </c:forEach>
            <c:if test="${pageInfo.hasNextPage}">
                <a href="?pageNum=${pageInfo.nextPage}" class="page-link">&raquo;</a>
            </c:if>
        </div>

        <p class="page-info">第 ${pageInfo.pageNum} / ${pageInfo.pages} 页</p>
    </main>
</body>
</html>
