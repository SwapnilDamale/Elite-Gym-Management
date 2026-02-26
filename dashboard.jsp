<%@ page import="javax.servlet.http.*,java.util.*" %>

<%
String username = (String) session.getAttribute("username");
String age = (String) session.getAttribute("age");
String mobile = (String) session.getAttribute("mobile");
String email = (String) session.getAttribute("email");
String plan = (String) session.getAttribute("plan");
String loginTime = (String) session.getAttribute("loginTime");

if(username == null){
    response.sendRedirect("gymRegistration.jsp");
}

String success = request.getParameter("success");
%>

<html>
<head>
<title>Dashboard</title>
<style>
body {
    font-family: Arial;
    background:#e6f2ff;
    text-align:center;
    margin-top:100px;
}
.box {
    display:inline-block;
    padding:30px;
    background:white;
    border-radius:10px;
    width:400px;
}
.success {
    color:green;
    font-weight:bold;
}
</style>
</head>

<body>

<div class="box">

<% if("true".equals(success)) { %>
<p class="success">Registration Successful!</p>
<% } %>

<h2>Welcome, <%= username %> </h2>

<p><b>Age:</b> <%= age %></p>
<p><b>Mobile:</b> <%= mobile %></p>
<p><b>Email:</b> <%= email %></p>
<p><b>Plan:</b> <%= plan %></p>
<p><b>Login Time:</b> <%= loginTime %></p>

<hr>

<h3>Cookie Information:</h3>

<%
Cookie[] cookies = request.getCookies();
if(cookies != null){
    for(Cookie c : cookies){
        if(c.getName().equals("GymUser")){
%>
<p>Cookie Stored User: <%= c.getValue() %></p>
<%
        }
    }
}
%>

<br>
<a href="logout.jsp">Logout</a>

</div>

</body>
</html>
