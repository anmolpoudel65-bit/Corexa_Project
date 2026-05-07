<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Corexa</title>
    <link rel="shortcut icon" type="image/x-icon" href="${contextPath}/resources/logo/logo.png">
    <link rel="stylesheet" href="${contextPath}/assets/css/corexa.css">
</head>
<body class="cx-auth">
    <main class="cx-auth-shell">
        <section class="cx-auth-card">
            <a href="${contextPath}/home" class="cx-brand" aria-label="Corexa home">
                <span class="cx-brand__mark">CX</span>
                <span>Corexa</span>
            </a>

            <h1>Welcome back</h1>
            <p>Sign in with your Corexa username and password.</p>

            <c:if test="${not empty error}">
                <div class="cx-form-alert"><c:out value="${error}" /></div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="cx-form-alert cx-form-alert--success"><c:out value="${success}" /></div>
            </c:if>

            <form action="${contextPath}/login" method="post" class="cx-auth-form">
                <div class="cx-form-field">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" autocomplete="username" required>
                </div>

                <div class="cx-form-field">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" autocomplete="current-password" required>
                </div>

                <label class="cx-check-row">
                    <input type="checkbox" name="rememberMe" value="true">
                    <span>Remember this browser</span>
                </label>

                <button type="submit" class="cx-submit">Sign in</button>
            </form>

            <p class="cx-auth-footer">
                New to Corexa? <a href="${contextPath}/register">Create an account</a>
            </p>
        </section>
    </main>

    <script src="${contextPath}/assets/js/corexa-ui.js"></script>
</body>
</html>
