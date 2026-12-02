<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html><head><title>Login</title><link rel="stylesheet" href="css/style.css"></head><body>
<%@ include file="navbar.jsp" %><div class="auth"><h1>Welcome Back</h1><p>Login to continue shopping.</p>
<% if(request.getParameter("error")!=null){ %><div class="error"><%=request.getParameter("error")%></div><% } %>
<% if(request.getParameter("registered")!=null){ %><div class="success">Registration successful. Please login.</div><% } %>
<form action="login" method="post"><label>Email</label><input type="email" name="email" required>
<label>Password</label><input type="password" name="password" required><button type="submit">Login</button></form>
<p>New customer? <a href="register.jsp">Create an account</a></p></div></body></html>
