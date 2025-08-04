<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
 Double id=Double.parseDouble(request.getParameter("id"));
 try
 {
	 Class.forName("com.mysql.cj.jdbc.Driver");
 }
 catch(ClassNotFoundException e)
 {
	 out.println("Error in loading");
 }
 try
 {
	 Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/college?user=root&password=Piyush@@0000");
	 PreparedStatement ps=con.prepareStatement("delete from student where id=?");
	 ps.setDouble(1,id);
	 int x=ps.executeUpdate();
	 if(x>0)
	 {   request.setAttribute("msg","<font size=5 color=red>delete student complete</font>");
		 %>
		    <jsp:forward page="delete.jsp"></jsp:forward>
		 <% 
	   
	 } 
	 else
	 {   request.setAttribute("msg","<font size=5 color= blue>Not delete Student</font>");
		 %>
		  <jsp:forward page="delete.jsp"></jsp:forward>
		 <% 
	 }	 
 }
 catch(SQLException e)
 {
	 request.setAttribute("msg","<font size=5 color= red>Not delete Student</font>");
	 %>
	  <jsp:forward page="delete.jsp"></jsp:forward>
	 <% 
 }
%>
</body>
</html>