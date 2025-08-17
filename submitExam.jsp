<%@ page import="java.sql.*,java.util.*" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
String role = (String) session.getAttribute("role");
if(userId==null || !"student".equals(role)) { response.sendRedirect("../index.jsp"); return; }
String DB_URL = "jdbc:mysql://localhost:3306/descriptive_test?useSSL=false&serverTimezone=UTC";
String DB_USER = "altUser"; String DB_PASS = "altUser1.";
String examIdStr = request.getParameter("examId"); if(examIdStr==null){ out.println("No exam selected"); return; }
int examId = Integer.parseInt(examIdStr);
Connection conn=null;
try{
  Class.forName("com.mysql.cj.jdbc.Driver"); conn = DriverManager.getConnection(DB_URL,DB_USER,DB_PASS);
  conn.setAutoCommit(false);
  PreparedStatement insSub = conn.prepareStatement("INSERT INTO submissions (exam_id,student_id) VALUES (?,?)", Statement.RETURN_GENERATED_KEYS);
  insSub.setInt(1, examId); insSub.setInt(2, userId); insSub.executeUpdate();
  ResultSet g = insSub.getGeneratedKeys(); g.next(); int submissionId = g.getInt(1);

  // iterate request params for answers (ans_<questionId>)
  Enumeration<String> names = request.getParameterNames();
  PreparedStatement insAns = conn.prepareStatement("INSERT INTO answers (submission_id,question_id,answer_text) VALUES (?,?,?)");
  while(names.hasMoreElements()){
    String n = names.nextElement();
    if(n.startsWith("ans_")){
      String qidStr = n.substring(4);
      String txt = request.getParameter(n);
      insAns.setInt(1, submissionId);
      insAns.setInt(2, Integer.parseInt(qidStr));
      insAns.setString(3, txt);
      insAns.addBatch();
    }
  }
  insAns.executeBatch(); conn.commit();
  out.println("<script>alert('Exam submitted successfully');location='dashboard.jsp';</script>");
}catch(Exception e){ try{ if(conn!=null)conn.rollback(); }catch(Exception ee){} out.println("Err: "+e.getMessage()); }
finally{ try{ if(conn!=null) conn.close(); }catch(Exception e){} }
%>