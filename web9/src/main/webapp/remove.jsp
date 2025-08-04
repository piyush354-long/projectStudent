<%@ page import="com.univ.daoimpl.StudentDaoImpl" %>
<%@ page import="com.univ.pojo.Student" %>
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
       Student s=new Student();
        try
        {
        	s.setId(Integer.parseInt(request.getParameter("id")));
        }	
        catch(NumberFormatException e)
        {
        	out.println("only number allowed");
        }
        StudentDaoImpl daoimpl=new StudentDaoImpl();
        if(daoimpl.deleteStudent(s))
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
%>
</body>
</html>