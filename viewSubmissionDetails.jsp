<%@ page import="java.sql.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"teacher".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
String subIdStr = request.getParameter("submissionId");
if(subIdStr==null){ out.println("No submission selected"); return; }
int subId = Integer.parseInt(subIdStr);
String update = request.getParameter("update");
if("true".equals(update)){
  // process grading updates (marks[] and ansid[])
  String[] marks = request.getParameterValues("marks");
  String[] ansids = request.getParameterValues("ansid");
  Connection con = null;
  try{
    Class.forName("com.mysql.cj.jdbc.Driver"); con = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
    for(int i=0;i<ansids.length;i++){
      PreparedStatement up = con.prepareStatement("UPDATE answers SET marks_awarded=? WHERE id=?");
      up.setInt(1,Integer.parseInt(marks[i])); up.setInt(2,Integer.parseInt(ansids[i])); up.executeUpdate();
    }
    out.println("<script>alert('Marks updated');location='viewSubmissions.jsp';</script>"); return;
  }catch(Exception e){ out.println(e.getMessage()); }
  finally{ try{ if(con!=null) con.close(); }catch(Exception e){} }
}
%>
<!DOCTYPE html>
<html>
<head><meta charset="utf-8"><title>Grade Submission</title>
<style>body{font-family:Arial;padding:18px}.card{background:#fff;padding:12px;border-radius:8px;box-shadow:0 8px 18px rgba(0,0,0,0.06)}label{font-weight:bold}</style>
</head>
<body>
<h2>Grade Submission #<%=subId%></h2>
<form method="post" action="viewSubmissionDetails.jsp?submissionId=<%=subId%>&update=true">
  <div class="card">
    <%
    Connection conn=null;
    try{
      Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
      PreparedStatement ps = conn.prepareStatement("SELECT a.id as ansid,q.qno,q.qtext,a.answer_text,a.marks_awarded,q.marks FROM answers a JOIN questions q ON a.question_id=q.id WHERE a.submission_id=? ORDER BY q.qno");
      ps.setInt(1,subId);
      ResultSet rs = ps.executeQuery();
      while(rs.next()){
    %>
    <div style="margin-bottom:16px">
      <label>Q<%=rs.getInt("qno")%> ( <%=rs.getInt("marks")%> )</label>
      <div><b>Question:</b> <%=rs.getString("qtext")%></div>
      <div><b>Answer:</b> <pre style="white-space:pre-wrap"><%=rs.getString("answer_text")%></pre></div>
      <div><label>Marks awarded:</label>
        <input type="number" name="marks" value="<%=rs.getInt("marks_awarded")%>" style="width:100px;" />
        <input type="hidden" name="ansid" value="<%=rs.getInt("ansid")%>" />
      </div>
    </div>
    <% }
    }catch(Exception e){ out.println("Err: "+e.getMessage()); }
    finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
    %>
    <button type="submit" style="background:#06b6d4;color:#fff;padding:8px 12px;border-radius:6px;border:0">Save marks</button>
  </div>
</form>
</body>
</html>