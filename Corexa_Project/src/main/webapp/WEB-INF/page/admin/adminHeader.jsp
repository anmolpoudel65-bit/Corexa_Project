<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<%@ page import="jakarta.servlet.http.HttpSession"%>
<%@ page import="jakarta.servlet.http.HttpServletRequest"%>

<%
HttpSession userSession = request.getSession(false);
String currentUser = (String) (userSession != null ? userSession.getAttribute("username") : null);
pageContext.setAttribute("currentUser", currentUser);
%>
<link rel="stylesheet" type="text/css" href="${contextPath}/css/adminHeader.css" />

<header class="admin-header">
    <div class="header-left">
        <div class="greeting">
            <span class="greeting-text">Welcome back,</span>
            <span class="admin-name">${not empty currentUser ? currentUser : 'Admin'}</span>
        </div>
        <div class="date-time" id="currentDateTime"></div>
    </div>
    
    <div class="header-right">
        <div class="header-actions">
            <button class="icon-btn" id="refreshBtn" onclick="window.location.reload();" title="Refresh">
                <i class="fa-solid fa-arrows-rotate"></i>
            </button>
            <button class="icon-btn" id="fullscreenBtn" onclick="toggleFullscreen()" title="Fullscreen">
                <i class="fa-solid fa-expand"></i>
            </button>
        </div>
        
        <div class="user-profile">
            <img src="${contextPath}/resources/user/${user.imageUrl}" 
                 onerror="this.src='${contextPath}/resources/logo/onez.svg'"
                 alt="Profile" class="profile-image">
            <div class="profile-info">
                <span class="profile-name">${currentUser}</span>
                <span class="profile-role">Administrator</span>
            </div>
            <i class="fa-solid fa-chevron-down dropdown-icon"></i>
        </div>
    </div>
</header>

<script>
    // Update live date and time
    function updateDateTime() {
        const now = new Date();
        const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric', hour: '2-digit', minute: '2-digit' };
        document.getElementById('currentDateTime').innerText = now.toLocaleDateString('en-US', options);
    }
    updateDateTime();
    setInterval(updateDateTime, 60000);
    
    // Fullscreen toggle
    function toggleFullscreen() {
        if (!document.fullscreenElement) {
            document.documentElement.requestFullscreen();
        } else {
            document.exitFullscreen();
        }
    }
</script>