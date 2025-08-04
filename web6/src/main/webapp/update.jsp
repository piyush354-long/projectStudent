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
        background-color: #f4f8fb;
        margin: 0;
        padding: 0;
        text-align: center;
    }

    h1 {
        color: #ffc107;
        margin-top: 40px;
        font-weight: bold;
    }

    fieldset {
        width: 350px;
        margin: 20px auto;
        border: 2px solid #ffc107;
        border-radius: 10px;
        padding: 25px;
        background-color: #fff;
        box-shadow: 64px 64px 12px 40px rgba(0,0,0,0.4);
    }

    legend {
        font-size: 18px;
        font-weight: bold;
        color: #ffc107;
    }

    label {
        display: block;
        text-align: left;
        margin: 10px 0 5px 0;
        font-weight: bold;
    }

    input[type="text"] {
        width: 100%;
        padding: 8px;
        box-sizing: border-box;
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    input[type="submit"] {
        margin-top: 20px;
        padding: 10px 20px;
        background-color: #ffc107;
        color: black;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #e0a800;
    }

    a {
        display: inline-block;
        margin-top: 15px;
        color: #007bff;
        text-decoration: none;
    }

    a:hover {
        text-decoration: underline;
    }

    .message {
        color: green;
        font-weight: bold;
        margin-bottom: 15px;
    }
</style>
</head>
<body>
<h1>Update STUDENT </h1>
<main>
<center>
<div>
<fieldset>
<legend>Update Student</legend>
<br>
 <%
    String msg=(String)request.getAttribute("msg");
    if(msg!=null)
    {
    	out.println(msg);
    }
 
 %>
<br><br>
<form action="ups.jsp">
 <label for="id">Student ID</label>
 <input type="text" id="id" name="id" placeholder="Enter the your id">
 <br><br>
 <label for="name">Student name</label>
 <input type="text" id="name" name="name" placeholder="Enter the your name">
 <br><br>
 <label for="course"> course</label>
 <input type="text" id="course" name="course" placeholder="Enter the your course">
 <br><br>
 <label for="section"> section</label>
 <input type="text" id="section" name="section" placeholder="Enter the your section">
 <br><br>
 <label for="colleges">college</label>
 <input type="text" id="colleges" name="colleges" placeholder="Enter the your colleges">
 <br><br>
 <input type="submit" value="UPDATE">
 <a href="home.jsp">Back to home</a>
 </form>
</fieldset>
</div>
</center>
</main>
</body>
</html>