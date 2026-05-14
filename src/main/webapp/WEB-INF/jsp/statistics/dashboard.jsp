<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>统计报表</title>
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
            --info: #60a5fa;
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
            margin-bottom: 36px;
            animation: fadeIn 0.5s ease-out both;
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

        /* Stat Cards */
        .stat-cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 36px;
            animation: fadeIn 0.5s ease-out 0.1s both;
        }

        .stat-card {
            background: linear-gradient(145deg, var(--surface), rgba(22, 33, 62, 0.8));
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 28px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            border-color: var(--border-hover);
            transform: translateY(-2px);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            width: 100px;
            height: 100px;
            border-radius: 50%;
            opacity: 0.05;
            transform: translate(30%, -30%);
        }

        .stat-card:nth-child(1)::before { background: var(--gold); }
        .stat-card:nth-child(2)::before { background: var(--info); }
        .stat-card:nth-child(3)::before { background: var(--success); }

        .stat-card-label {
            font-size: 11px;
            font-weight: 600;
            color: var(--text-muted);
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .stat-card-value {
            font-family: 'Playfair Display', serif;
            font-size: 42px;
            font-weight: 700;
            letter-spacing: -1px;
        }

        .stat-card:nth-child(1) .stat-card-value { color: var(--gold); }
        .stat-card:nth-child(2) .stat-card-value { color: var(--info); }
        .stat-card:nth-child(3) .stat-card-value { color: var(--success); }

        .stat-card-desc {
            font-size: 12px;
            color: var(--text-secondary);
            margin-top: 8px;
        }

        /* Section */
        .dashboard-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            animation: fadeIn 0.5s ease-out 0.2s both;
        }

        .chart-card {
            background: linear-gradient(145deg, var(--surface), rgba(22, 33, 62, 0.8));
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 28px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
        }

        .chart-title {
            font-family: 'Playfair Display', serif;
            font-size: 18px;
            font-weight: 600;
            color: var(--cream);
            margin-bottom: 6px;
        }

        .chart-subtitle {
            font-size: 12px;
            color: var(--text-muted);
            margin-bottom: 24px;
        }

        /* Bar chart - avg score by course */
        .bar-chart {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .bar-row {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .bar-label {
            width: 90px;
            font-size: 13px;
            color: var(--text-secondary);
            text-align: right;
            flex-shrink: 0;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .bar-track {
            flex: 1;
            height: 28px;
            background: rgba(0, 0, 0, 0.25);
            border-radius: 6px;
            overflow: hidden;
            position: relative;
        }

        .bar-fill {
            height: 100%;
            border-radius: 6px;
            transition: width 1s ease-out;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: flex-end;
            padding-right: 10px;
        }

        .bar-fill span {
            font-size: 12px;
            font-weight: 600;
            color: var(--charcoal);
            text-shadow: 0 1px 2px rgba(0,0,0,0.1);
        }

        .bar-fill.excellent { background: linear-gradient(90deg, var(--gold), var(--gold-light)); }
        .bar-fill.good { background: linear-gradient(90deg, var(--info), #93c5fd); }
        .bar-fill.pass { background: linear-gradient(90deg, var(--warning), #fde68a); }
        .bar-fill.fail { background: linear-gradient(90deg, var(--danger), #fca5a5); }

        /* Score distribution - donut chart via CSS */
        .distribution {
            display: flex;
            align-items: center;
            gap: 36px;
        }

        .donut-wrapper {
            position: relative;
            width: 160px;
            height: 160px;
            flex-shrink: 0;
        }

        .donut {
            width: 160px;
            height: 160px;
            border-radius: 50%;
            position: relative;
        }

        .donut-center {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 80px;
            height: 80px;
            background: var(--surface);
            border-radius: 50%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            z-index: 2;
        }

        .donut-center-value {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            font-weight: 700;
            color: var(--cream);
        }

        .donut-center-label {
            font-size: 10px;
            color: var(--text-muted);
            letter-spacing: 1px;
        }

        .distribution-legend {
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .legend-dot {
            width: 10px;
            height: 10px;
            border-radius: 3px;
            flex-shrink: 0;
        }

        .legend-dot.excellent { background: var(--gold); }
        .legend-dot.good { background: var(--info); }
        .legend-dot.pass { background: var(--warning); }
        .legend-dot.fail { background: var(--danger); }

        .legend-text {
            font-size: 13px;
            color: var(--text-secondary);
        }

        .legend-count {
            font-weight: 600;
            color: var(--text-primary);
            margin-left: auto;
        }

        .legend-pct {
            font-size: 12px;
            color: var(--text-muted);
            width: 40px;
            text-align: right;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 48px 20px;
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
            <a href="/student/list" class="nav-item">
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
            <a href="/statistics/dashboard" class="nav-item active">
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
            <h1 class="page-title">统计报表</h1>
            <p class="page-subtitle">数据概览与分析</p>
        </div>

        <!-- Summary Cards -->
        <div class="stat-cards">
            <div class="stat-card">
                <div class="stat-card-label">学生总数</div>
                <div class="stat-card-value">${stats.studentCount}</div>
                <div class="stat-card-desc">注册学生人数</div>
            </div>
            <div class="stat-card">
                <div class="stat-card-label">课程总数</div>
                <div class="stat-card-value">${stats.courseCount}</div>
                <div class="stat-card-desc">开设课程数</div>
            </div>
            <div class="stat-card">
                <div class="stat-card-label">成绩记录</div>
                <div class="stat-card-value">${stats.gradeCount}</div>
                <div class="stat-card-desc">已录入成绩条数</div>
            </div>
        </div>

        <!-- Charts -->
        <div class="dashboard-grid">
            <!-- Course Avg Score Bar Chart -->
            <div class="chart-card">
                <div class="chart-title">课程平均成绩</div>
                <div class="chart-subtitle">各课程成绩平均水平</div>
                <c:choose>
                    <c:when test="${not empty stats.avgScoreByCourse}">
                        <div class="bar-chart">
                            <c:forEach items="${stats.avgScoreByCourse}" var="item">
                                <div class="bar-row">
                                    <div class="bar-label">${item.courseName}</div>
                                    <div class="bar-track">
                                        <div class="bar-fill ${item.avgScore >= 90 ? 'excellent' : item.avgScore >= 80 ? 'good' : item.avgScore >= 60 ? 'pass' : 'fail'}"
                                             style="width: ${item.avgScore}%;">
                                            <span>${item.avgScore}</span>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div class="empty-icon">&#128202;</div>
                            <p>暂无成绩数据</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Score Distribution -->
            <div class="chart-card">
                <div class="chart-title">成绩分布</div>
                <div class="chart-subtitle">按等级统计成绩占比</div>
                <c:choose>
                    <c:when test="${not empty stats.scoreDistribution}">
                        <c:set var="totalDist" value="0"/>
                        <c:forEach items="${stats.scoreDistribution}" var="item">
                            <c:set var="totalDist" value="${totalDist + item.count}"/>
                        </c:forEach>
                        <div class="distribution">
                            <div class="donut-wrapper">
                                <c:set var="excellentCount" value="0"/>
                                <c:set var="goodCount" value="0"/>
                                <c:set var="passCount" value="0"/>
                                <c:set var="failCount" value="0"/>
                                <c:forEach items="${stats.scoreDistribution}" var="item">
                                    <c:choose>
                                        <c:when test="${item.level == '优秀'}"><c:set var="excellentCount" value="${item.count}"/></c:when>
                                        <c:when test="${item.level == '良好'}"><c:set var="goodCount" value="${item.count}"/></c:when>
                                        <c:when test="${item.level == '及格'}"><c:set var="passCount" value="${item.count}"/></c:when>
                                        <c:when test="${item.level == '不及格'}"><c:set var="failCount" value="${item.count}"/></c:when>
                                    </c:choose>
                                </c:forEach>
                                <c:set var="excellentPct" value="${totalDist > 0 ? (excellentCount * 100 / totalDist) : 0}"/>
                                <c:set var="goodPct" value="${totalDist > 0 ? (goodCount * 100 / totalDist) : 0}"/>
                                <c:set var="passPct" value="${totalDist > 0 ? (passCount * 100 / totalDist) : 0}"/>
                                <c:set var="failPct" value="${totalDist > 0 ? (failCount * 100 / totalDist) : 0}"/>
                                <div class="donut" style="background: conic-gradient(
                                    var(--gold) 0deg ${excellentPct * 3.6}deg,
                                    var(--info) ${excellentPct * 3.6}deg ${(excellentPct + goodPct) * 3.6}deg,
                                    var(--warning) ${(excellentPct + goodPct) * 3.6}deg ${(excellentPct + goodPct + passPct) * 3.6}deg,
                                    var(--danger) ${(excellentPct + goodPct + passPct) * 3.6}deg 360deg
                                );">
                                    <div class="donut-center">
                                        <div class="donut-center-value">${totalDist}</div>
                                        <div class="donut-center-label">TOTAL</div>
                                    </div>
                                </div>
                            </div>
                            <div class="distribution-legend">
                                <div class="legend-item">
                                    <div class="legend-dot excellent"></div>
                                    <span class="legend-text">优秀 (90+)</span>
                                    <span class="legend-count">${excellentCount}</span>
                                    <span class="legend-pct"><fmt:formatNumber value="${excellentPct}" maxFractionDigits="1"/>%</span>
                                </div>
                                <div class="legend-item">
                                    <div class="legend-dot good"></div>
                                    <span class="legend-text">良好 (80-89)</span>
                                    <span class="legend-count">${goodCount}</span>
                                    <span class="legend-pct"><fmt:formatNumber value="${goodPct}" maxFractionDigits="1"/>%</span>
                                </div>
                                <div class="legend-item">
                                    <div class="legend-dot pass"></div>
                                    <span class="legend-text">及格 (60-79)</span>
                                    <span class="legend-count">${passCount}</span>
                                    <span class="legend-pct"><fmt:formatNumber value="${passPct}" maxFractionDigits="1"/>%</span>
                                </div>
                                <div class="legend-item">
                                    <div class="legend-dot fail"></div>
                                    <span class="legend-text">不及格 (&lt;60)</span>
                                    <span class="legend-count">${failCount}</span>
                                    <span class="legend-pct"><fmt:formatNumber value="${failPct}" maxFractionDigits="1"/>%</span>
                                </div>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="empty-state">
                            <div class="empty-icon">&#128202;</div>
                            <p>暂无成绩数据</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </main>
</body>
</html>
