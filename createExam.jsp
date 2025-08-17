<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"teacher".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
String title = request.getParameter("title");
String instructions = request.getParameter("instructions");
String duration = request.getParameter("duration");
int createdId = -1;
if(title!=null){
  Connection conn = null;
  try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    PreparedStatement ps = conn.prepareStatement("INSERT INTO exams (title,instructions,duration,created_by) VALUES (?,?,?,?)", Statement.RETURN_GENERATED_KEYS);
    ps.setString(1, title);
    ps.setString(2, instructions);
    ps.setInt(3, Integer.parseInt(duration));
    ps.setInt(4, userId);
    ps.executeUpdate();
    ResultSet g = ps.getGeneratedKeys(); if(g.next()) createdId = g.getInt(1);
    response.sendRedirect("addQuestion.jsp?examId="+createdId);
    return;
  }catch(Exception e){ out.println("DB error: "+e.getMessage()); }
  finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8"><title>Create Exam</title>
<style>
body{font-family:Verdana;background:#f3f7fb;padding:30px}
.card{background:#fff;padding:20px;border-radius:10px;max-width:800px;margin:0 auto}
label{display:block;margin-top:10px}
input,textarea{width:100%;padding:8px;margin-top:6px;border-radius:6px;border:1px solid #ddd}
.btn{background:#06b6d4;color:#fff;padding:10px 14px;border-radius:8px;border:0;margin-top:12px}
</style>
</head>
<body>
<div class="card">
  <h2>Create New Exam</h2>
  <form method="post" action="createExam.jsp">
    <label>Title</label><input type="text" name="title" required />
    <label>Instructions</label><textarea name="instructions" rows="4"></textarea>
    <label>Duration (minutes)</label><input type="number" name="duration" value="60" />
    <button class="btn">Create Add Questions</button>
  </form>
</div>
</body>
</html>