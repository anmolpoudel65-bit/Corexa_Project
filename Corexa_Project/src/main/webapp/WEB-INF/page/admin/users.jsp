<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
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
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>Customer Management | ONEZ Admin</title>
    <link rel="shortcut icon" type="x-icon" href="${pageContext.request.contextPath}/resources/logo/logo.png">
    <c:set var="contextPath" value="${pageContext.request.contextPath}" />
    <link rel="stylesheet" type="text/css" href="${contextPath}/css/user.css" />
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
            
            <a href="${contextPath}/admin/orders" class="side-nav">
                <div class="content">
                    <p>Orders</p>
                    <i class="fa-solid fa-boxes-stacked"></i>
                </div>
            </a>
            
            <a href="${contextPath}/modifyUsers" class="side-nav active">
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
            <h1><i class="fa-solid fa-users"></i> Customer Management</h1>
            <p>View and manage registered customers</p>
        </div>

        <!-- Stats Cards (by address) -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-location-dot"></i>
                </div>
                <div class="stat-info">
                    <h2 class="stat-number">${empty Kathmandu ? 0 : Kathmandu}</h2>
                    <p class="stat-label">Kathmandu</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-map-pin"></i>
                </div>
                <div class="stat-info">
                    <h2 class="stat-number">${empty Lalitpur ? 0 : Lalitpur}</h2>
                    <p class="stat-label">Lalitpur</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-city"></i>
                </div>
                <div class="stat-info">
                    <h2 class="stat-number">${empty Bhaktapur ? 0 : Bhaktapur}</h2>
                    <p class="stat-label">Bhaktapur</p>
                </div>
            </div>
        </div>

        <!-- Alert messages -->
        <c:if test="${not empty error}">
            <div class="alert error">${error}</div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert success">${success}</div>
        </c:if>

        <!-- Users Table -->
        <div class="users-container">
            <div class="table-header">
                <div class="user-stats">
                    <div class="stat-badge"><i class="fa-solid fa-user-group"></i> Total Customers: ${userList.size()}</div>
                </div>
                <div class="search-box">
                    <i class="fa-solid fa-search"></i>
                    <input type="text" id="userSearch" placeholder="Search by name, email or phone..." onkeyup="filterUsers()">
                </div>
            </div>

            <div class="table-wrapper">
                <table class="users-table" id="usersTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Full Name</th>
                            <th>Address</th>
                            <th>Email</th>
                            <th>Phone Number</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${userList}">
                            <tr class="user-row" 
                                data-name="${user.firstName} ${user.lastName}" 
                                data-email="${user.email}" 
                                data-phone="${user.number}">
                                <td class="user-id">${user.id}</td>
                                <td class="user-name">${user.firstName} ${user.lastName}</td>
                                <td class="user-address">${user.address.name}</td>
                                <td class="user-email">${user.email}</td>
                                <td class="user-phone">${user.number}</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty userList}">
                            <tr class="empty-row">
                                <td colspan="5">👥 No customers found.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>
</body>
</html>