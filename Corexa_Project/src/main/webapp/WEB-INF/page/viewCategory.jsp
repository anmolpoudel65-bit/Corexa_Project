<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<c:choose>
    <c:when test="${param.category == 'Consoles'}">
        <c:set var="collectionTitle" value="Controller" />
    </c:when>
    <c:when test="${empty param.category || param.category == 'All'}">
        <c:set var="collectionTitle" value="All Products" />
    </c:when>
    <c:otherwise>
        <c:set var="collectionTitle" value="${param.category}" />
    </c:otherwise>
</c:choose>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${collectionTitle}" /> | Corexa Collection</title>
    <link rel="shortcut icon" type="image/x-icon" href="${contextPath}/resources/logo/logo.png">
    <link rel="stylesheet" href="${contextPath}/assets/css/corexa.css">
</head>
<body class="cx-page">
    <header class="cx-site-header">
        <div class="cx-site-header__inner">
            <a href="${contextPath}/home" class="cx-brand" aria-label="Corexa home">
                <span class="cx-brand__mark">CX</span>
                <span>Corexa</span>
            </a>

            <nav class="cx-nav" data-mobile-menu>
                <a href="${contextPath}/home">Home</a>
                <a href="${contextPath}/viewCategory" class="${empty param.category || param.category == 'All' ? 'is-active' : ''}">All</a>
                <a href="${contextPath}/viewCategory?category=Keyboard" class="${param.category == 'Keyboard' ? 'is-active' : ''}">Keyboards</a>
                <a href="${contextPath}/viewCategory?category=Mouse" class="${param.category == 'Mouse' ? 'is-active' : ''}">Mouse</a>
                <a href="${contextPath}/viewCategory?category=Consoles" class="${param.category == 'Consoles' ? 'is-active' : ''}">Controllers</a>
            </nav>

            <div class="cx-header-actions">
                <a href="${contextPath}/search" class="cx-icon-link" aria-label="Search">S</a>
                <a href="${contextPath}/wishlist" class="cx-icon-link" aria-label="Wishlist">W</a>
                <a href="${contextPath}/cart" class="cx-icon-link" aria-label="Cart">C</a>
                <button type="button" class="cx-menu-button" data-mobile-menu-toggle aria-expanded="false" aria-label="Open menu">M</button>
            </div>
        </div>
    </header>

    <main class="cx-shell">
        <section class="cx-collection-hero">
            <p class="cx-eyebrow">Collection</p>
            <h1>Explore <c:out value="${collectionTitle}" /> gear.</h1>
            <p>Find the gear that fits your setup, then add it straight to your cart.</p>
        </section>

        <div class="cx-collection-toolbar">
            <nav class="cx-category-nav" aria-label="Product categories">
                <a href="${contextPath}/viewCategory?category=All" class="${empty param.category || param.category == 'All' ? 'is-active' : ''}">All</a>
                <a href="${contextPath}/viewCategory?category=Keyboard" class="${param.category == 'Keyboard' ? 'is-active' : ''}">Keyboard</a>
                <a href="${contextPath}/viewCategory?category=Mouse" class="${param.category == 'Mouse' ? 'is-active' : ''}">Mouse</a>
                <a href="${contextPath}/viewCategory?category=Consoles" class="${param.category == 'Consoles' ? 'is-active' : ''}">Controller</a>
                <a href="${contextPath}/viewCategory?category=Headset" class="${param.category == 'Headset' ? 'is-active' : ''}">Headset</a>
                <a href="${contextPath}/viewCategory?category=Monitor" class="${param.category == 'Monitor' ? 'is-active' : ''}">Monitor</a>
                <a href="${contextPath}/viewCategory?category=Storage" class="${param.category == 'Storage' ? 'is-active' : ''}">Storage</a>
            </nav>

            <button type="button" class="cx-view-toggle" data-view-toggle>Toggle dense view</button>
        </div>

        <c:choose>
            <c:when test="${not empty products}">
                <section class="cx-collection-grid" data-collection-grid>
                    <c:forEach var="product" items="${products}">
                        <article class="cx-product-card cx-collection-card">
                            <span class="cx-chip"><c:out value="${product.category}" /></span>
                            <a href="${contextPath}/viewProduct?productId=${product.productId}" class="cx-product-card__image">
                                <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                            </a>
                            <h3><c:out value="${product.productName}" /></h3>
                            <p><c:out value="${product.description}" /></p>
                            <div class="cx-card-meta">
                                <strong>Rs. <c:out value="${product.price}" /></strong>
                                <form action="${contextPath}/cart/add" method="post" class="cx-form-mini">
                                    <input type="hidden" name="productId" value="${product.productId}">
                                    <input type="hidden" name="quantity" value="1">
                                    <button type="submit" class="cx-card-button">Add</button>
                                </form>
                            </div>
                        </article>
                    </c:forEach>
                </section>
            </c:when>
            <c:otherwise>
                <div class="cx-empty">No products found for this collection.</div>
            </c:otherwise>
        </c:choose>
    </main>

    <script src="${contextPath}/assets/js/corexa-ui.js"></script>
</body>
</html>
