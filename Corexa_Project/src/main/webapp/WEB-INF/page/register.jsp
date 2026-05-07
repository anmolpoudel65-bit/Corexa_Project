<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Corexa</title>
    <link rel="shortcut icon" type="image/x-icon" href="${contextPath}/resources/logo/logo.png">
    <link rel="stylesheet" href="${contextPath}/assets/css/corexa.css">
</head>
<body class="cx-auth">
    <main class="cx-auth-shell">
        <section class="cx-auth-card cx-auth-card--wide">
            <div class="cx-auth-panel cx-auth-panel--brand">
                <a href="${contextPath}/home" class="cx-brand" aria-label="Corexa home">
                    <span class="cx-brand__mark">CX</span>
                    <span>Corexa</span>
                </a>

                <div>
                    <p class="cx-eyebrow">Player profile</p>
                    <h1>Create your Corexa account.</h1>
                    <p>Build your profile and get ready to shop your next setup.</p>
                </div>

                <p>Already registered? <a href="${contextPath}/login">Sign in</a></p>
            </div>

            <div class="cx-auth-panel">
                <h1>Sign up</h1>
                <p>Tell us where to send account updates and order details.</p>

                <c:if test="${not empty error}">
                    <div class="cx-form-alert"><c:out value="${error}" /></div>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="cx-form-alert cx-form-alert--success"><c:out value="${success}" /></div>
                </c:if>

                <form action="${contextPath}/register" method="post" enctype="multipart/form-data" class="cx-auth-form cx-signup-form">
                    <div class="cx-form-field">
                        <label for="firstName">First name</label>
                        <input type="text" id="firstName" name="firstName" value="${fn:escapeXml(firstName)}" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="lastName">Last name</label>
                        <input type="text" id="lastName" name="lastName" value="${fn:escapeXml(lastName)}" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="username">Username</label>
                        <input type="text" id="username" name="username" value="${fn:escapeXml(username)}" autocomplete="username" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="dob">Date of birth</label>
                        <input type="date" id="dob" name="dob" value="${fn:escapeXml(dob)}" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="gender">Gender</label>
                        <select id="gender" name="gender" required>
                            <option value="">Select gender</option>
                            <option value="male" ${gender == 'male' ? 'selected' : ''}>Male</option>
                            <option value="female" ${gender == 'female' ? 'selected' : ''}>Female</option>
                        </select>
                    </div>

                    <div class="cx-form-field">
                        <label for="email">Email address</label>
                        <input type="email" id="email" name="email" value="${fn:escapeXml(email)}" autocomplete="email" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="phoneNumber">Phone number</label>
                        <input type="tel" id="phoneNumber" name="phoneNumber" value="${fn:escapeXml(phoneNumber)}" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="address">Address</label>
                        <input type="text" id="address" name="address" value="${fn:escapeXml(address)}" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" autocomplete="new-password" required>
                    </div>

                    <div class="cx-form-field">
                        <label for="retypePassword">Confirm password</label>
                        <input type="password" id="retypePassword" name="retypePassword" autocomplete="new-password" required>
                    </div>

                    <div class="cx-form-field cx-form-field--full">
                        <label for="image">Profile image</label>
                        <input type="file" id="image" name="image" accept="image/png,image/jpeg,image/gif" required>
                        <span class="cx-file-note">Accepted formats: jpg, jpeg, png, gif.</span>
                    </div>

                    <div class="cx-form-field cx-form-field--full">
                        <button type="submit" class="cx-submit">Create account</button>
                    </div>
                </form>
            </div>
        </section>
    </main>

    <script src="${contextPath}/assets/js/corexa-ui.js"></script>
</body>
</html>
