<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"student".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
%>
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Student Dashboard</title>
<style>body{font-family:Arial;padding:20px}table{width:100%;border-collapse:collapse}th,td{padding:8px;border-bottom:1px solid #eee}.btn{background:#06b6d4;color:#fff;padding:6px 10px;border-radius:8px;text-decoration:none}</style>
</head>
<body>
  <h2>Welcome, <%=session.getAttribute("username")%> (Student)</h2>
  <a class="btn" href="../logout.jsp">Logout</a>
  <h3 style="margin-top:18px">Available Exams</h3>
  <table>
    <tr><th>ID</th><th>Title</th><th>Instructions</th><th>Action</th></tr>
    <%
    Connection conn=null;
    try{
      Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
      PreparedStatement ps = conn.prepareStatement("SELECT id,title,instructions,duration FROM exams ORDER BY created_at DESC");
      ResultSet rs = ps.executeQuery();
      while(rs.next()){
    %>
    <tr>
      <td><%=rs.getInt("id")%></td>
      <td><%=rs.getString("title")%></td>
      <td><pre style="white-space:pre-wrap"><%=rs.getString("instructions")%></pre></td>
      <td><a class="btn" href="takeExam.jsp?examId=<%=rs.getInt("id")%>">Take Exam</a></td>
    </tr>
    <% }
    }catch(Exception e){ out.println("Err: "+e.getMessage()); }
    finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
    %>
  </table>
</body>
</html>