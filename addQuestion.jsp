<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"teacher".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
String examIdStr = request.getParameter("examId");
if(examIdStr==null){ out.println("<script>alert('No exam selected');location='dashboard.jsp';</script>"); return; }
int examId = Integer.parseInt(examIdStr);
String qtext = request.getParameter("qtext");
String marks = request.getParameter("marks");
if(qtext!=null){
  Connection conn=null;
  try{
    Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
    // find next qno
    PreparedStatement pr = conn.prepareStatement("SELECT COALESCE(MAX(qno),0)+1 as nextq FROM questions WHERE exam_id=?");
    pr.setInt(1, examId);
    ResultSet r = pr.executeQuery(); r.next(); int nextq = r.getInt("nextq");

    PreparedStatement ps = conn.prepareStatement("INSERT INTO questions (exam_id,qno,qtext,marks) VALUES (?,?,?,?)");
    ps.setInt(1, examId); ps.setInt(2, nextq); ps.setString(3, qtext); ps.setInt(4, Integer.parseInt(marks));
    ps.executeUpdate();
    response.sendRedirect("addQuestion.jsp?examId="+examId);
    return;
  }catch(Exception e){ out.println("Error: "+e.getMessage()); }
  finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8"><title>Add Questions</title>
<style>
body{font-family:Arial;background:#f5f9ff;padding:30px}
.wrap{max-width:900px;margin:0 auto}
.card{background:#fff;padding:16px;border-radius:10px;box-shadow:0 6px 24px rgba(0,0,0,0.06)}
input,textarea{width:100%;padding:8px;margin-top:6px;border-radius:6px;border:1px solid #ddd}
.btn{background:#0ea5a0;color:#fff;padding:8px 12px;border-radius:8px;border:0}
.q{padding:10px;border-bottom:1px solid #eee}
</style>
</head>
<body>
<div class="wrap">
  <div class="card">
    <h2>Add Question to Exam #<%=examId%></h2>
    <form method="post" action="addQuestion.jsp?examId=<%=examId%>">
      <label>Question text</label>
      <textarea name="qtext" rows="4" required></textarea>
      <label>Marks</label>
      <input type="number" name="marks" value="5" />
      <button class="btn" type="submit">Add Question</button>
    </form>
  </div>
  <div class="card" style="margin-top:12px">
    <h3>Existing Questions</h3>
    <div>
      <%
      Connection conn=null;
      try{
        Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
        PreparedStatement ps = conn.prepareStatement("SELECT qno,qtext,marks FROM questions WHERE exam_id=? ORDER BY qno");
        ps.setInt(1,examId);
        ResultSet rs = ps.executeQuery();
        while(rs.next()){
      %>
      <div class="q"><b>Q<%=rs.getInt("qno")%> ( <%=rs.getInt("marks")%> ):</b> <%=rs.getString("qtext")%></div>
      <% }
      }catch(Exception e){ out.println("Err: "+e.getMessage()); }
      finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
      %>
    </div>
  </div>
</div>
</body>
</html>