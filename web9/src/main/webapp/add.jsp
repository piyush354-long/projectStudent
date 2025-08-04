<%@page import="com.univ.daoimpl.StudentDaoImpl"%>
<%@page import="com.univ.pojo.Student"%>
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
    	  
      }
      s.setName(request.getParameter("name"));
      s.setCourse(request.getParameter("course"));
      s.setSection(request.getParameter("section"));
      StudentDaoImpl daoimpl=new StudentDaoImpl();
      if(daoimpl.addStudent(s))
	 {   request.setAttribute("msg","<font size=5 color=green>Insert student complete</font>");
		 %>
		    <jsp:forward page="insert.jsp"></jsp:forward>
		 <% 
	   
	 } 
	 else
	 {   request.setAttribute("msg","<font size=5 color= red>Not Insert Student</font>");
		 %>
		  <jsp:forward page="insert.jsp"></jsp:forward>
		 <% 
	 }	 
%>
</body>
</html>