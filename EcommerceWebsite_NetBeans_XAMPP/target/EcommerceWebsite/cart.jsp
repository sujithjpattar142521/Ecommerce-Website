<%@ page isELIgnored="true" contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html><html><head><title>Cart</title><link rel="stylesheet" href="css/style.css"></head><body>
<%@ include file="navbar.jsp" %><div class="page"><h1>Shopping Cart</h1><div id="cart"></div></div>
<script>
function render(){let c=JSON.parse(localStorage.getItem('cart')||'[]'), box=document.getElementById('cart');
if(!c.length){box.innerHTML='<div class="empty">Your cart is empty.<br><br><a class="btn" href="products">Continue Shopping</a></div>';return;}
let total=0; let html='<div class="cartbox">'; c.forEach((x,i)=>{total+=x.price*x.qty;html+=`<div class="cartrow"><b>${x.name}</b><span>₹${(x.price*x.qty).toFixed(2)}</span><span>Qty: ${x.qty}</span><button onclick="removeItem(${i})">Remove</button></div>`});
html+=`<hr><h2>Total: ₹${total.toFixed(2)}</h2><button onclick="checkout()">Checkout</button></div>`;box.innerHTML=html;}
function removeItem(i){let c=JSON.parse(localStorage.getItem('cart')||'[]');c.splice(i,1);localStorage.setItem('cart',JSON.stringify(c));render();}
function checkout(){if(!document.querySelector('.welcome')){alert('Please login before checkout.');location.href='login.jsp';return;} alert('Demo checkout: payment gateway can be connected here.');}
render();
</script></body></html>
