<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>编辑成绩</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Noto+Sans+SC:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
        :root { --charcoal: #1a1a2e; --surface: #1e2a45; --gold: #e2b04a; --gold-light: #f0d078; --gold-dim: rgba(226,176,74,0.15); --cream: #f5f0e8; --text-primary: #e8e2d9; --text-muted: rgba(245,240,232,0.35); --border: rgba(226,176,74,0.08); --text-secondary: rgba(245,240,232,0.6); }
        body { font-family: 'Noto Sans SC', sans-serif; background: var(--charcoal); color: var(--text-primary); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .form-page { width: 520px; animation: fadeIn 0.5s ease-out; }
        @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
        .form-header { margin-bottom: 32px; }
        .form-header h1 { font-family: 'Playfair Display', serif; font-size: 28px; color: var(--cream); }
        .form-header p { font-size: 13px; color: var(--text-muted); margin-top: 6px; }
        .form-card { background: linear-gradient(145deg, var(--surface), rgba(22,33,62,0.9)); border: 1px solid var(--border); border-radius: 14px; padding: 36px; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        .form-row.full { grid-template-columns: 1fr; }
        .form-group label { display: block; font-size: 11px; font-weight: 600; color: var(--text-muted); letter-spacing: 2px; text-transform: uppercase; margin-bottom: 8px; }
        .form-group input, .form-group select { width: 100%; padding: 12px 16px; background: rgba(0,0,0,0.25); border: 1px solid var(--border); border-radius: 8px; color: var(--text-primary); font-family: 'Noto Sans SC', sans-serif; font-size: 14px; outline: none; transition: all 0.3s; }
        .form-group input:focus, .form-group select:focus { border-color: var(--gold); box-shadow: 0 0 0 3px var(--gold-dim); }
        .form-group select { cursor: pointer; }
        .form-group select option { background: var(--surface); }
        .form-actions { display: flex; gap: 12px; margin-top: 28px; }
        .btn { display: inline-flex; align-items: center; padding: 12px 24px; border-radius: 8px; font-family: 'Noto Sans SC', sans-serif; font-size: 14px; font-weight: 500; text-decoration: none; cursor: pointer; transition: all 0.2s; border: none; }
        .btn-primary { background: linear-gradient(135deg, var(--gold), var(--gold-light)); color: var(--charcoal); }
        .btn-primary:hover { transform: translateY(-1px); box-shadow: 0 6px 20px rgba(226,176,74,0.25); }
        .btn-ghost { background: transparent; border: 1px solid var(--border); color: var(--text-secondary); }
        .btn-ghost:hover { background: var(--surface); }
    </style>
</head>
<body>
<div class="form-page">
    <div class="form-header"><h1>编辑成绩</h1><p>修改成绩信息</p></div>
    <div class="form-card">
        <form action="/grade/edit" method="post">
            <input type="hidden" name="id" value="${grade.id}">
            <div class="form-row full">
                <div class="form-group">
                    <label>学生</label>
                    <select name="studentId" required>
                        <c:forEach items="${students}" var="s">
                            <option value="${s.id}" ${s.id == grade.studentId ? 'selected' : ''}>${s.studentNo} - ${s.name}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-row full">
                <div class="form-group">
                    <label>课程</label>
                    <select name="courseId" required>
                        <c:forEach items="${courses}" var="c">
                            <option value="${c.id}" ${c.id == grade.courseId ? 'selected' : ''}>${c.courseNo} - ${c.courseName}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group"><label>成绩</label><input type="number" step="0.01" min="0" max="100" name="score" value="${grade.score}" required></div>
                <div class="form-group"><label>学期</label><input type="text" name="semester" value="${grade.semester}" required></div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>考试类型</label>
                    <select name="examType">
                        <option value="期末" ${grade.examType == '期末' ? 'selected' : ''}>期末</option>
                        <option value="期中" ${grade.examType == '期中' ? 'selected' : ''}>期中</option>
                        <option value="补考" ${grade.examType == '补考' ? 'selected' : ''}>补考</option>
                    </select>
                </div>
                <div class="form-group"></div>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">保存</button>
                <a href="/grade/list" class="btn btn-ghost">返回</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
