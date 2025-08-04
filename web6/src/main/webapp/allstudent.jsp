<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.SQLException"%>
<%@ page import="java.sql.ResultSet" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
        table {
            width: 60%;
            border-collapse: collapse;
            margin: 30px auto;
            font-size: 18px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #007bff;
            color: white;
        }
    </style>
</head>
<body>
<center>
<h1>List of all student</h1>
<br><br>
<hr>
<br>
<table>
<tr>
<th>S.No</th>
<th>Id</th>
<th>name</th>
<th>couse</th>
<th>section</th>
<th>colleges</th>
</tr>
<%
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
	PreparedStatement ps=con.prepareStatement("select*from student");
	ResultSet rs=ps.executeQuery();
	int i=1;
	while(rs.next())
	{
		%>
		<tr>
		    <td><%=i %></td>
		    <td><%= rs.getString("id") %></td>
		     <td><%= rs.getString("name") %></td>
		      <td><%= rs.getString("course") %></td>
		       <td><%= rs.getString("section") %></td>
		       <td><%= rs.getString("colleges") %></td>
		</tr>
		<% 
		i++;
	}
}
catch(SQLException e)
{
	
}
%>
<br>
<b>
</table>
<a href=home.jsp>Back to home</a>
</center>
</body>
</html>