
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
        color: #17a2b8;
        margin-top: 40px;
        font-weight: bold;
    }

    fieldset {
        width: 350px;
        margin: 20px auto;
        border: 2px solid #17a2b8;
        border-radius: 10px;
        padding: 25px;
        background-color: #fff;
        box-shadow:64px 64px 12px 40px rgba(0,0,0,0.4);
    }

    legend {
        font-size: 18px;
        font-weight: bold;
        color: #17a2b8;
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
        background-color: #17a2b8;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #138496;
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
</style>
</head>
<body>
<h1>Student Search page</h1>
<br>
<br><br>
<main>
<center>
<div>
<fieldset>
<legend>Student Details show</legend>
<form action="show.jsp">
 <label for="id">Student Id </label>
 <input type="text" name="id" id="id" placeholder="Enter Student id">
 <br><br>
 <input type="submit" value="Search">
 <a href="home.jsp">Back to home</a>
</form>
</fieldset>
</div>
</center>
</main>
</body>
</html>