<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>我的成绩</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Noto+Sans+SC:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
        :root {
            --charcoal: #1a1a2e; --surface: #1e2a45;
            --gold: #e2b04a; --gold-dim: rgba(226,176,74,0.15);
            --cream: #f5f0e8; --text-primary: #e8e2d9; --text-secondary: rgba(245,240,232,0.6);
            --text-muted: rgba(245,240,232,0.35); --border: rgba(226,176,74,0.08);
            --success: #4ade80; --danger: #f87171;
        }
        body { font-family: 'Noto Sans SC', sans-serif; background: var(--charcoal); color: var(--text-primary); min-height: 100vh; }

        .top-bar { padding: 20px 40px; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid var(--border); }
        .top-bar .brand { display: flex; align-items: center; gap: 12px; }
        .top-bar .brand-icon { width: 32px; height: 32px; border: 2px solid var(--gold); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-family: 'Playfair Display', serif; font-size: 12px; font-weight: 700; color: var(--gold); }
        .top-bar .brand-name { font-family: 'Playfair Display', serif; font-size: 16px; color: var(--cream); }
        .logout-btn { padding: 8px 16px; background: rgba(248,113,113,0.08); border: 1px solid rgba(248,113,113,0.15); border-radius: 8px; color: var(--danger); font-family: 'Noto Sans SC', sans-serif; font-size: 13px; text-decoration: none; transition: all 0.2s; }
        .logout-btn:hover { background: rgba(248,113,113,0.15); }

        .main { max-width: 900px; margin: 40px auto; padding: 0 20px; }
        .page-title { font-family: 'Playfair Display', serif; font-size: 32px; color: var(--cream); margin-bottom: 8px; animation: fadeIn 0.5s ease-out both; }
        .page-subtitle { font-size: 13px; color: var(--text-muted); margin-bottom: 32px; animation: fadeIn 0.5s ease-out 0.05s both; }

        .stats-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 32px; animation: fadeIn 0.5s ease-out 0.1s both; }
        .stat-card { background: linear-gradient(145deg, var(--surface), rgba(22,33,62,0.9)); border: 1px solid var(--border); border-radius: 12px; padding: 20px 24px; }
        .stat-label { font-size: 11px; color: var(--text-muted); letter-spacing: 2px; text-transform: uppercase; margin-bottom: 8px; }
        .stat-value { font-family: 'Playfair Display', serif; font-size: 28px; font-weight: 600; color: var(--gold); }
        .stat-value.success { color: var(--success); }
        .stat-value.danger { color: var(--danger); }

        .table-wrapper { background: linear-gradient(145deg, var(--surface), rgba(22,33,62,0.8)); border: 1px solid var(--border); border-radius: 14px; overflow: hidden; box-shadow: 0 8px 32px rgba(0,0,0,0.15); animation: fadeIn 0.5s ease-out 0.15s both; }
        table { width: 100%; border-collapse: collapse; }
        thead th { padding: 16px 20px; text-align: left; font-size: 11px; font-weight: 600; color: var(--text-muted); letter-spacing: 2px; text-transform: uppercase; background: rgba(0,0,0,0.15); border-bottom: 1px solid var(--border); }
        tbody tr { transition: background 0.15s; }
        tbody tr:hover { background: var(--gold-dim); }
        tbody td { padding: 14px 20px; font-size: 14px; border-bottom: 1px solid var(--border); font-weight: 300; }
        tbody tr:last-child td { border-bottom: none; }
        .score { font-weight: 600; font-size: 15px; }
        .score-excellent { color: var(--success); }
        .score-good { color: #93bbfd; }
        .score-pass { color: var(--text-primary); }
        .score-fail { color: var(--danger); }
        .grade-label { display: inline-block; font-size: 11px; padding: 2px 8px; border-radius: 4px; margin-left: 8px; font-weight: 500; }
        .grade-excellent { background: rgba(74,222,128,0.12); color: var(--success); }
        .grade-good { background: rgba(147,187,253,0.12); color: #93bbfd; }
        .grade-pass { background: rgba(245,240,232,0.08); color: var(--text-secondary); }
        .grade-fail { background: rgba(248,113,113,0.12); color: var(--danger); }
        .exam-type { padding: 3px 10px; border-radius: 20px; font-size: 12px; background: rgba(226,176,74,0.08); color: var(--gold); }

        @keyframes fadeIn { from { opacity: 0; transform: translateY(12px); } to { opacity: 1; transform: translateY(0); } }
    </style>
</head>
<body>
    <div class="top-bar">
        <div class="brand">
            <div class="brand-icon">SG</div>
            <div class="brand-name">学生成绩管理系统</div>
        </div>
        <div style="display:flex;align-items:center;gap:16px;">
            <span style="font-size:13px;color:var(--text-secondary);">${currentUser.realName}</span>
            <a href="/logout" class="logout-btn">退出</a>
        </div>
    </div>

    <div class="main">
        <h1 class="page-title">我的成绩</h1>
        <p class="page-subtitle">${currentUser.realName} 同学，以下是你的成绩记录</p>

        <div class="stats-row">
            <div class="stat-card">
                <div class="stat-label">课程总数</div>
                <div class="stat-value">${grades.size()}</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">最高分</div>
                <div class="stat-value success">
                    <c:set var="maxScore" value="0"/>
                    <c:forEach items="${grades}" var="g">
                        <c:if test="${g.score > maxScore}">
                            <c:set var="maxScore" value="${g.score}"/>
                        </c:if>
                    </c:forEach>
                    ${maxScore}
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-label">不及格</div>
                <div class="stat-value danger">
                    <c:set var="failCount" value="0"/>
                    <c:forEach items="${grades}" var="g">
                        <c:if test="${g.score < 60}">
                            <c:set var="failCount" value="${failCount + 1}"/>
                        </c:if>
                    </c:forEach>
                    ${failCount} 门
                </div>
            </div>
        </div>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>课程</th>
                        <th>成绩</th>
                        <th>学期</th>
                        <th>考试类型</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${grades}" var="grade">
                        <tr>
                            <td>${grade.courseName}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${grade.score >= 90}">
                                        <span class="score score-excellent">${grade.score}</span>
                                        <span class="grade-label grade-excellent">优秀</span>
                                    </c:when>
                                    <c:when test="${grade.score >= 80}">
                                        <span class="score score-good">${grade.score}</span>
                                        <span class="grade-label grade-good">良好</span>
                                    </c:when>
                                    <c:when test="${grade.score >= 60}">
                                        <span class="score score-pass">${grade.score}</span>
                                        <span class="grade-label grade-pass">及格</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="score score-fail">${grade.score}</span>
                                        <span class="grade-label grade-fail">不及格</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${grade.semester}</td>
                            <td><span class="exam-type">${grade.examType}</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
