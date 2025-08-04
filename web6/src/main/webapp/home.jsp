<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #eef2f7;
        margin: 0;
        padding: 0;
        text-align: center;
    }

    h1 {
        color: #2c3e50;
        margin-top: 40px;
        font-weight: bold;
    }

    fieldset {
        width: 300px;
        margin: 0 auto;
        border-radius: 8px;
        padding: 20px;
        border: 2px solid #007bff;
        background-color: #fff;
        box-shadow: 64px 64px 12px 40px rgba(0,0,0,0.4);
    }

    legend {
        font-size: 18px;
        font-weight: bold;
        color: #007bff;
    }

    ul {
        list-style-type: none;
        padding: 0;
    }

    li {
        margin: 15px 0;
    }

    a {
        text-decoration: none;
        color: #2c3e50;
        font-size: 16px;
    }

    a:hover {
        color: #007bff;
        text-decoration: underline;
    }

    .message {
        margin-top: 20px;
        color: green;
        font-weight: bold;
    }
</style>
</head>
<body>
<center>
<b>
<h1> Student Home Page </h1> 
<br>
 <%
    String msg=(String)request.getAttribute("msg");
    if(msg!=null)
    {
    	out.println(msg);
    }
 
 %>
<br><br> 
<div>
<table>
<tr> 
<td>
<fieldset>
<legend>Student Section</legend>
<ul>
<li>
    <a href="insert.jsp">➕ Insert value</a>
</li>
<li>
    <a href="delete.jsp">🗑️delete value</a>
</li>
<li>
    <a href="update.jsp">✏️update value</a>
</li>
<li>
    <a href="ones.jsp">👨‍🎓 Student details</a>
</li>
<li>
<a  href="allstudent.jsp">👨‍🎓 List Student</a>
</li>
<center>
<li>
<a href="out.jsp">Logout</a>
</li>
</center>
</ul>
</fieldset>
</td>
</tr>
</table>
</div>
</b>
</center>
</body>
</html>