<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,javax.servlet.http.*" %>

<%
String errorMessage = (String) request.getAttribute("errorMessage");
String nameVal = (String) request.getAttribute("nameVal");
String ageVal = (String) request.getAttribute("ageVal");
String mobileVal = (String) request.getAttribute("mobileVal");
String emailVal = (String) request.getAttribute("emailVal");
String planVal = (String) request.getAttribute("planVal");

if (errorMessage == null) errorMessage = "";
if (nameVal == null) nameVal = "";
if (ageVal == null) ageVal = "";
if (mobileVal == null) mobileVal = "";
if (emailVal == null) emailVal = "";
if (planVal == null) planVal = "";
%>

<!DOCTYPE html>
<html>
<head>
<title>Elite Gym Registration</title>
<style>
body {
    font-family: Arial;
    background: linear-gradient(135deg,#141e30,#243b55);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
    color:white;
}
.container {
    background:#1f2933;
    padding:30px;
    width:400px;
    border-radius:15px;
}
input, select {
    width:100%;
    padding:8px;
    margin-top:8px;
    border-radius:8px;
}
button {
    margin-top:15px;
    padding:10px;
    width:100%;
    background:#00ffcc;
    border:none;
}
.error { color:red; margin-top:10px; }
</style>
</head>
<body>

<div class="container">
<h2 align="center">Elite Gym Registration</h2>

<form method="post" action="GymServlet">

Name:
<input type="text" name="name" value="<%= nameVal %>" required>

Age:
<input type="number" name="age" value="<%= ageVal %>" required>

Mobile:
<input type="text" name="mobile" value="<%= mobileVal %>" required>

Email:
<input type="email" name="email" value="<%= emailVal %>" required>

Plan:
<select name="plan">
<option value="">Select</option>
<option>Basic</option>
<option>Standard</option>
<option>Premium</option>
</select>

Password:
<input type="password" name="password" required>

Confirm Password:
<input type="password" name="confirmPassword" required>

<input type="hidden" name="loginTime" value="<%= new Date() %>">

<button type="submit">Register</button>

</form>

<% if(!errorMessage.equals("")) { %>
<p class="error"><%= errorMessage %></p>
<% } %>

</div>

</body>
</html>
