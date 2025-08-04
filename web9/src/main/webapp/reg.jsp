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
    }

    h1 {
        color: #1e90ff;
        margin-top: 40px;
    }

    form {
        background-color: #ffffff;
        border: 1px solid #ccc;
        border-radius: 8px;
        padding: 30px;
        width: 320px;
        box-shadow: 64px 64px 12px 40px rgba(0,0,0,0.4);
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    input[type="submit"] {
        background-color: #007bff;
        color: white;
        padding: 10px 15px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

    a {
        margin-left: 10px;
        text-decoration: none;
        color: #007BFF;
    }

    a:hover {
        text-decoration: underline;
    }

    address {
        margin-top: 30px;
        color: #555;
    }

    hr {
        border: none;
        height: 1px;
        background-color: red;
        width: 80%;
    }
</style>
 
</head>
<body>
   <center>
<h1 style="color : blue" >Govt Holakar Science Collge </h1>
<br>
<%
  String msg=(String)request.getAttribute("msg");
  if(msg!=null)
  {
	  out.println(msg);
  }
%>
<br><br>
<hr style="color:red">
<form action="saveuser.jsp">
<h3>Registation form</h3>
Username<input type="text" id="user" name="username" placeholder="Enter the username">
<br><br>
Password<input type="password"  name="password" placeholder="Enter the password">
<br><br>
<input type="submit" vlaue="Register here">
<a href="login.jsp">Back to login page</a>
</form>
<br><br>
<address>
Govt holkar Science College indore
</address>
</center>
</body>
</html>