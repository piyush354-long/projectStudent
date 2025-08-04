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
 String name=request.getParameter("name");
 String course=request.getParameter("course");
 String section=request.getParameter("section");
 String colleges=request.getParameter("colleges");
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
	 PreparedStatement ps=con.prepareStatement("update student set id=?,name=?,course=?,section=? where colleges=?");
	 ps.setDouble(1, id);
	 ps.setString(2,name);
	 ps.setString(3,course);
	 ps.setString(4,section);
	 ps.setString(5,colleges);
	 int x=ps.executeUpdate();
	 if(x>0)
	 {   request.setAttribute("msg","<font size=5 color=green>Update student complete</font>");
		 %>
		    <jsp:forward page="update.jsp"></jsp:forward>
		 <% 
	   
	 } 
	 else
	 {   request.setAttribute("msg","<font size=5 color= red>Not update Student</font>");
		 %>
		  <jsp:forward page="update.jsp"></jsp:forward>
		 <% 
	 }	 
 }
 catch(SQLException e)
 {
	 request.setAttribute("msg","<font size=5 color= red>Not Update Student</font>");
	 %>
	  <jsp:forward page="update.jsp"></jsp:forward>
	 <% 
 }
%>
</body>
</html>