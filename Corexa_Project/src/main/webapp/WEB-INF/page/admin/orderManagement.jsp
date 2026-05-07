<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="jakarta.servlet.http.HttpSession"%>
<%@ page import="jakarta.servlet.http.HttpServletRequest"%>

<%
HttpSession userSession = request.getSession(false);
String currentUser = (String) (userSession != null ? userSession.getAttribute("username") : null);
pageContext.setAttribute("currentUser", currentUser);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
    <link rel="shortcut icon" type="x-icon" href="${pageContext.request.contextPath}/resources/logo/logo.png">
    <title>Order Management | ONEZ Admin</title>
    <c:set var="contextPath" value="${pageContext.request.contextPath}" />
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/orderManagement.css" />
    <script src="https://kit.fontawesome.com/91fb88d05c.js" crossorigin="anonymous"></script>
</head>
<body>
<div class="mainparent">
    <!-- MODERN SIDEBAR -->
    <nav class="sidebar">
        <div class="side-bar-content">   
            <div class="logo">    
                <img src="${contextPath}/resources/logo/logoWhite.png" alt="ONEZ Logo" class="logo-img"/>    
            </div> 
            
            <a href="${contextPath}/adminDashboard" class="side-nav">
                <div class="content">
                    <p>Dashboard</p>
                    <i class="fa-solid fa-table-columns"></i>
                </div>
            </a>
            
            <a href="${contextPath}/admin/orders" class="side-nav active">
                <div class="content">
                    <p>Orders</p>
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>
            </a>
            
            <a href="${contextPath}/modifyUsers" class="side-nav">
                <div class="content">
                    <p>Customers</p>
                    <i class="fa-solid fa-users"></i>
                </div>
            </a>
            
            <a href="${contextPath}/products" class="side-nav">
                <div class="content">
                    <p>Products</p>
                    <i class="fa-solid fa-cube"></i>
                </div>
            </a>
        </div>  
        
        <div>
            <form action="${contextPath}/logout" method="post">
                <input type="submit" class="logout-btn" value="Logout" />
            </form>
        </div>
    </nav>
    
    <!-- MAIN CONTENT -->
    <main class="dashboard">
        <jsp:include page="adminHeader.jsp"/>
        
        <div class="page-header">
            <h1><i class="fa-solid fa-truck-fast"></i> Manage Orders</h1>
            <p>View and update order statuses</p>
        </div>
        
        <!-- Alert messages -->
        <c:if test="${not empty message}">
            <div class="alert success">${message}</div>
            <c:remove var="message" scope="session"/>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert error">${error}</div>
            <c:remove var="error" scope="session"/>
        </c:if>
        
        <!-- Orders Table Container -->
        <div class="orders-container">
            <div class="orders-header">
                <div class="order-stats">
                    <div class="stat-badge"><i class="fa-solid fa-list"></i> Total Orders: ${orders.size()}</div>
                </div>
                <div class="search-box">
                    <i class="fa-solid fa-search"></i>
                    <input type="text" id="orderSearch" placeholder="Search by order ID or customer..." onkeyup="filterOrders()">
                </div>
            </div>
            
            <div class="table-wrapper">
                <table class="orders-table" id="ordersTable">
                    <thead>
                        <tr>
                            <th>Products</th>
                            <th>Customer</th>
                            <th>Order ID</th>
                            <th>Status</th>
                            <th>Address</th>
                            <th>Order Date</th>
                            <th>Payment</th>
                            <th>Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${orders}">
                            <tr class="order-row" data-order-id="${order.orderId}" data-customer="${order.user.firstName} ${order.user.lastName}">
                                <td class="product-images-cell">
                                    <div class="product-thumbnails">
                                        <c:forEach var="item" items="${order.items}" end="2">
                                            <img src="${pageContext.request.contextPath}/resources/product/${item.product.productImage}" 
                                                 alt="${item.product.productName}" 
                                                 class="thumbnail-img"
                                                 onerror="this.src='${contextPath}/resources/logo/onez.svg'">
                                        </c:forEach>
                                        <c:if test="${order.items.size() > 3}">
                                            <span class="more-badge">+${order.items.size() - 3}</span>
                                        </c:if>
                                    </div>
                                </td>
                                <td class="customer-cell">
                                    <strong>${order.user.firstName} ${order.user.lastName}</strong>
                                </td>
                                <td class="order-id-cell">#${order.orderId}</td>
                                <td class="status-cell">
                                    <form action="${pageContext.request.contextPath}/admin/orders" method="post" class="status-form">
                                        <input type="hidden" name="action" value="updateStatus">
                                        <input type="hidden" name="orderId" value="${order.orderId}">
                                        <select name="status" class="status-select ${order.orderStatus.toLowerCase()}" onchange="this.form.submit()">
                                            <option value="Pending" ${order.orderStatus eq 'Pending' ? 'selected' : ''}>Pending</option>
                                            <option value="Processing" ${order.orderStatus eq 'Processing' ? 'selected' : ''}>Processing</option>
                                            <option value="Completed" ${order.orderStatus eq 'Completed' ? 'selected' : ''}>Completed</option>
                                            <option value="Cancelled" ${order.orderStatus eq 'Cancelled' ? 'selected' : ''}>Cancelled</option>
                                        </select>
                                    </form>
                                </td>
                                <td class="address-cell">
                                    <c:if test="${not empty order.user.address}">
                                        ${order.user.address.name}
                                    </c:if>
                                </td>
                                <td class="date-cell">${order.orderDate}</td>
                                <td class="payment-cell">${order.paymentMethod}</td>
                                <td class="total-cell">
                                    <fmt:formatNumber value="${order.totalPrice}" type="currency" currencySymbol="Rs."/>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty orders}">
                            <tr class="empty-row">
                                <td colspan="8">✨ No orders found. ✨</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>

<script>
function filterOrders() {
    let input = document.getElementById('orderSearch').value.toLowerCase();
    let rows = document.querySelectorAll('#ordersTable tbody .order-row');
    rows.forEach(row => {
        let orderId = row.getAttribute('data-order-id');
        let customer = row.getAttribute('data-customer');
        if (orderId.includes(input) || (customer && customer.toLowerCase().includes(input))) {
            row.style.display = '';
        } else {
            row.style.display = 'none';
        }
    });
}
</script>
</body>
</html>