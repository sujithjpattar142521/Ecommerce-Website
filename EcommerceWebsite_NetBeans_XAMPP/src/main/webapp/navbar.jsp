<header>
<a class="logo" href="index.jsp">Shop<span>Zone</span></a>
<nav><a href="index.jsp">Home</a><a href="<%= request.getContextPath() %>/products">Products</a><a href="cart.jsp">Cart</a>
<% if(session.getAttribute("userId")==null){ %><a href="login.jsp">Login</a><a class="navbtn" href="register.jsp">Register</a>
<% } else { %><span class="welcome">Hi, <%=session.getAttribute("userName")%></span><a href="logout">Logout</a><% } %>
</nav></header>
