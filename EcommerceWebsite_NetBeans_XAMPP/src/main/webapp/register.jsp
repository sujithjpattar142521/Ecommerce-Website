<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html><head><title>Register</title><link rel="stylesheet" href="css/style.css"></head><body>
<%@ include file="navbar.jsp" %><div class="auth"><h1>Create Account</h1><p>Join ShopZone today.</p>
<% if(request.getParameter("error")!=null){ %><div class="error"><%=request.getParameter("error")%></div><% } %>
<form action="${pageContext.request.contextPath}/register" method="post"><label>Full Name</label><input type="text" name="name" required>
<label>Email</label><input type="email" name="email" required><label>Password</label>
<input type="password" name="password" minlength="6" required>
<button type="submit">Register</button></form><p>Already have an account? <a href="login.jsp">Login</a></p></div></body></html>
