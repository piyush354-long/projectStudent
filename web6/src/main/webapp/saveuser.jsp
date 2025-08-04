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
String username = request.getParameter("username");
String password = request.getParameter("password");

try
{
	Class.forName("com.mysql.cj.jdbc.Driver");
}
catch(ClassNotFoundException e)
{
	out.println("Error in loading drivers");
}

try
{
	Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/manage?user=root&password=Piyush@@0000");
	PreparedStatement ps = con.prepareStatement("insert into nows values(?,?)");
	ps.setString(1, username);
	ps.setString(2, password);
	int x = ps.executeUpdate();
	if(x>0)
	{
		request.setAttribute("msg","User register successfully ,Can Login Here");
		%>
		<jsp:forward page="login.jsp"></jsp:forward>
		<%
	}
	else
	{
		request.setAttribute("msg","User could not be register/Already Registerd");
		%>
		<jsp:forward page="reg.jsp"></jsp:forward>
		<%
	}
	
	
}
catch(SQLException e)
{
	request.setAttribute("msg","User could not be register/Already Registerd");
	%>
	<jsp:forward page="reg.jsp"></jsp:forward>
	<%
}

%>
</body>
</html>