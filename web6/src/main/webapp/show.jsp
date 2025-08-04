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
        a:hover {
        text-decoration: underline;
    }
     a {
        margin-left: 10px;
        text-decoration: none;
        color: #007BFF;
    </style>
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
	 PreparedStatement ps=con.prepareStatement("select*from student where id=?");
	 ps.setDouble(1,id);
	 ResultSet rs = ps.executeQuery();
	 if(rs.next()==true) { 
		 %>       
		         <h3>Student Details:</h3>
		         <table>
		             <tr>
		                 <th>ID</th>
		                 <th>Name</th>
		                 <th>Course</th>
		                 <th>Section</th>
		                 <th>Colleges</th>
		             </tr>
		             <tr>
		                 <td><%= rs.getString("id") %></td>
		                 <td><%= rs.getString("name") %></td>
		                 <td><%= rs.getString("course") %></td>
		                 <td><%= rs.getString("section") %></td>
		                 <td><%= rs.getString("colleges") %></td>
		             </tr>
		         </table>
		 <%
		   } else {
		 %>
		         <p style="color:red;">No student found with ID: <%= id %></p>
		 <%
		             }
		         } catch(Exception e) {
		             out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
		         } 
 %>
<br>
<br>
<center>
<a href="ones.jsp">Back to Search page </a>
</center>
</body>
</html>