<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html><head><title>ShopZone</title><link rel="stylesheet" href="css/style.css"></head>
<body>
<%@ include file="navbar.jsp" %>
<section class="hero">
  <div><p class="tag">NEW COLLECTION</p><h1>Everything you need.<br><span>One place.</span></h1>
  <p>Discover quality products at great prices.</p><a class="btn" href="<%= request.getContextPath() %>/products">Shop Now</a></div>
</section>
<section class="features"><div><b>🚚 Fast Delivery</b><small>Quick shipping across India</small></div><div><b>🔒 Secure Shopping</b><small>Your data stays protected</small></div><div><b>💳 Easy Checkout</b><small>Simple and convenient</small></div></section>
</body></html>
