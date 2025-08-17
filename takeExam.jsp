<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"student".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String examIdStr = request.getParameter("examId"); if(examIdStr==null){ out.println("No exam selected"); return; }
int examId = Integer.parseInt(examIdStr);
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
%>
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Take Exam</title>
<style>body{font-family:Arial;padding:20px}.card{background:#fff;padding:14px;border-radius:10px}textarea{width:100%;height:120px;padding:8px;border-radius:6px;border:1px solid #ddd}</style>
<script>
function confirmSubmit(){ return confirm('Are you sure you want to submit your answers? Once submitted you cannot change them.'); }
</script>
</head>
<body>
  <h2>Exam #<%=examId%></h2>
  <form method="post" action="submitExam.jsp" onsubmit="return confirmSubmit();">
    <input type="hidden" name="examId" value="<%=examId%>" />
    <div class="card">
      <%
      Connection conn=null; try{
        Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
        PreparedStatement ps = conn.prepareStatement("SELECT id,qno,qtext FROM questions WHERE exam_id=? ORDER BY qno");
        ps.setInt(1,examId); ResultSet rs = ps.executeQuery();
        while(rs.next()){
      %>
      <div style="margin-bottom:16px">
        <label><b>Q<%=rs.getInt("qno")%>:</b> <%=rs.getString("qtext")%></label>
        <textarea name="ans_<%=rs.getInt("id")%>"></textarea>
      </div>
      <% }
      }catch(Exception e){ out.println("Err: "+e.getMessage()); } finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
      %>
      <button type="submit" style="background:#06b6d4;color:#fff;padding:8px 12px;border-radius:6px;border:0">Submit Exam</button>
    </div>
  </form>
</body>
</html>