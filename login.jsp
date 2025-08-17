<%@ page import="java.sql.*" %>
<%
String username = request.getParameter("username");
String password = request.getParameter("password");
String role = request.getParameter("role");

String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; // change if needed
String DB_PASS = "altUser1."; // change if needed

Connection conn = null;
try{
  Class.forName("com.mysql.cj.jdbc.Driver");
  conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
  String sql = "SELECT id,username,role FROM users WHERE username=? AND password=? AND role=?";
  PreparedStatement ps = conn.prepareStatement(sql);
  ps.setString(1, username);
  ps.setString(2, password);
  ps.setString(3, role);
  ResultSet rs = ps.executeQuery();
  if(rs.next()){
    session.setAttribute("userId", rs.getInt("id"));
    session.setAttribute("username", rs.getString("username"));
    session.setAttribute("role", rs.getString("role"));
    if("teacher".equals(rs.getString("role"))){
      response.sendRedirect("teacher/dashboard.jsp");
    } else {
      response.sendRedirect("student/dashboard.jsp");
    }
    return;
  } else {
    out.println("<script>alert('Invalid login. Please check username/password/role.');location='index.jsp';</script>");
  }
} catch(Exception e){ out.println("DB error: "+e.getMessage()); }
finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
%>