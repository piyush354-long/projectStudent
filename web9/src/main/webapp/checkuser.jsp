<%@ page import="com.univ.daoimpl.UserInfoDaoImpl" %>
<%@ page import="com.univ.pojo.UserInfo" %>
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
    UserInfo u=new UserInfo();
    u.setUsername(request.getParameter("username"));
    u.setPassword(request.getParameter("password"));
    UserInfoDaoImpl daoimpl = new UserInfoDaoImpl();
    boolean isValid = daoimpl.checkuserCredential(u);
    	if(isValid==true)
	{
		request.setAttribute("msg", "<font size=3 color=green>Successfully registed </font>");
		%>
		   <jsp:forward page="home.jsp"></jsp:forward>
		<% 
	}
	else
	{
		request.setAttribute("msg","<font size=3 color=green> Invalid Username/password </font>");
		%>
		<jsp:forward page="login.jsp"></jsp:forward>
		<%
	}

%>
</body>
</html>