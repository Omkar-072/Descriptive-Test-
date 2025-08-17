<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"teacher".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
String examFilter = request.getParameter("examId");
%>
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Submissions</title>
<style>body{font-family:Arial;padding:20px}table{width:100%;border-collapse:collapse}th,td{padding:8px;border-bottom:1px solid #eee}.btn{background:#06b6d4;color:#fff;padding:6px 10px;border-radius:8px;text-decoration:none}</style>
</head>
<body>
  <h2>Submissions</h2>
  <a class="btn" href="dashboard.jsp">Back to Dashboard</a>
  <table style="margin-top:10px">
    <tr><th>ID</th><th>Exam</th><th>Student ID</th><th>Submitted At</th><th>Action</th></tr>
    <%
    Connection conn=null;
    try{
      Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
      String sql = "SELECT s.id as sid,e.title,s.student_id,s.submitted_at FROM submissions s JOIN exams e ON s.exam_id=e.id WHERE e.created_by=?";
      if(examFilter!=null){ sql += " AND e.id="+examFilter; }
      PreparedStatement ps = conn.prepareStatement(sql);
      ps.setInt(1,userId);
      ResultSet rs = ps.executeQuery();
      while(rs.next()){
    %>
    <tr>
      <td><%=rs.getInt("sid")%></td>
      <td><%=rs.getString("title")%></td>
      <td><%=rs.getInt("student_id")%></td>
      <td><%=rs.getTimestamp("submitted_at")%></td>
      <td><a class="btn" href="viewSubmissionDetails.jsp?submissionId=<%=rs.getInt("sid")%>">View / Grade</a></td>
    </tr>
    <% }
    }catch(Exception e){ out.println("Err: "+e.getMessage()); }
    finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
    %>
  </table>
</body>
</html>