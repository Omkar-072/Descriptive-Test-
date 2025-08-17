<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <title>Descriptive Test System - Login</title>
  <style>
    /* inline stylish CSS + small animation */
    body{font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin:0; height:100vh; background: linear-gradient(135deg,#0f172a,#0ea5a0); display:flex; align-items:center; justify-content:center;}
    .card{width:380px; background:rgba(255,255,255,0.06); padding:28px; border-radius:14px; box-shadow:0 8px 30px rgba(2,6,23,.6); color:#fff; backdrop-filter: blur(6px); animation:pop .6s ease;}
    @keyframes pop{from{transform:translateY(18px) scale(.98); opacity:0}to{transform:none; opacity:1}}
    h1{margin:0 0 10px 0; font-size:20px}
    label{display:block; margin-top:12px; font-size:13px; color:#d1fae5}
    input, select{width:100%; padding:10px; margin-top:6px; border-radius:8px; border:0; outline:none; font-size:14px}
    .btn{margin-top:16px; width:100%; padding:10px; background:linear-gradient(90deg,#06b6d4,#06b6d4); border-radius:10px; border:0; cursor:pointer; font-weight:700}
    .small{font-size:12px; color:#cfece6; margin-top:8px}
  </style>
</head>
<body>
  <div class="card">
    <h1>Descriptive Test System</h1>
    <p class="small">Login as teacher or student to continue.</p>
    <form method="post" action="login.jsp">
      <label>Username</label>
      <input type="text" name="username" required />
      <label>Password</label>
      <input type="password" name="password" required />
      <label>Role</label>
      <select name="role">
        <option value="student">Student</option>
        <option value="teacher">Teacher</option>
      </select>
      <button class="btn" type="submit">Sign in</button>
    </form>
    <p class="small">Demo users: <b>teacher1/teacher123</b>, <b>student1/student123</b></p>
  </div>
</body>
</html>