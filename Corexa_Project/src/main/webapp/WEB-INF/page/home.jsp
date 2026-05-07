<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Corexa | Gaming Store</title>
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
                <a href="${contextPath}/home" class="is-active">Home</a>
                <a href="${contextPath}/viewCategory?category=Keyboard">Keyboards</a>
                <a href="${contextPath}/viewCategory?category=Mouse">Mouse</a>
                <a href="${contextPath}/viewCategory?category=Consoles">Controllers</a>
                <a href="${contextPath}/viewCategory?category=Headset">Headsets</a>
            </nav>

            <div class="cx-header-actions">
                <a href="${contextPath}/search" class="cx-icon-link" aria-label="Search">S</a>
                <a href="${contextPath}/wishlist" class="cx-icon-link" aria-label="Wishlist">W</a>
                <a href="${contextPath}/cart" class="cx-icon-link" aria-label="Cart">C</a>
                <a href="${contextPath}/login" class="cx-icon-link" aria-label="Account">A</a>
                <button type="button" class="cx-menu-button" data-mobile-menu-toggle aria-expanded="false" aria-label="Open menu">M</button>
            </div>
        </div>
    </header>

    <main>
        <section class="cx-shell cx-hero">
            <div class="cx-hero__copy">
                <p class="cx-eyebrow">Gaming gear store</p>
                <h1>Build a faster, cleaner gaming desk.</h1>
                <p>Shop keyboards, mice, controllers, headsets, monitors, and PC essentials for a sharper setup.</p>
                <div class="cx-hero__actions">
                    <a href="${contextPath}/viewCategory" class="cx-primary-button">Shop products</a>
                    <a href="${contextPath}/contact" class="cx-secondary-button">Contact support</a>
                </div>
            </div>

            <aside class="cx-hero__spotlight" aria-label="Featured product">
                <c:choose>
                    <c:when test="${not empty products}">
                        <c:forEach var="product" items="${products}" begin="0" end="0">
                            <a class="cx-spotlight-card" href="${contextPath}/viewProduct?productId=${product.productId}">
                                <span class="cx-chip"><c:out value="${product.category}" /></span>
                                <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                                <div>
                                    <h2><c:out value="${product.productName}" /></h2>
                                    <p>From Rs. <c:out value="${product.price}" /></p>
                                </div>
                            </a>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="cx-spotlight-card">
                            <span class="cx-chip">Catalog</span>
                            <div class="cx-empty">Products will appear here after the catalog is loaded.</div>
                            <div>
                                <h2>Corexa Gear</h2>
                                <p>Connect your product database to populate this section.</p>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="cx-hero-metric-row">
                    <div class="cx-hero-metric">
                        <strong>8+</strong>
                        <span>Categories</span>
                    </div>
                    <div class="cx-hero-metric">
                        <strong>24/7</strong>
                        <span>Support</span>
                    </div>
                    <div class="cx-hero-metric">
                        <strong>30m</strong>
                        <span>Session care</span>
                    </div>
                </div>
            </aside>
        </section>

        <section class="cx-section">
            <div class="cx-shell">
                <div class="cx-section-heading">
                    <div>
                        <h2>The latest gear</h2>
                        <p>Fresh arrivals selected for your setup.</p>
                    </div>
                    <a href="${contextPath}/viewCategory" class="cx-secondary-button">View collection</a>
                </div>

                <c:choose>
                    <c:when test="${not empty products}">
                        <div class="cx-product-strip">
                            <c:forEach var="product" items="${products}">
                                <article class="cx-product-card">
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
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="cx-empty">No products are available right now.</div>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>

        <section class="cx-blue-band">
            <div class="cx-shell">
                <div class="cx-section-heading">
                    <div>
                        <h2>Best sellers</h2>
                        <p>Customer favorites, ready for daily play.</p>
                    </div>
                </div>

                <div class="cx-product-grid">
                    <c:forEach var="product" items="${products}" begin="0" end="3">
                        <article class="cx-product-card">
                            <span class="cx-chip">Best seller</span>
                            <a href="${contextPath}/viewProduct?productId=${product.productId}" class="cx-product-card__image">
                                <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                            </a>
                            <h3><c:out value="${product.productName}" /></h3>
                            <p>Stock: <c:out value="${product.quantity}" /></p>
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
                </div>
            </div>
        </section>

        <section class="cx-shell cx-section">
            <div class="cx-tabs" data-tabs="home-products">
                <button type="button" class="is-active" data-tab-target="featured">Featured</button>
                <button type="button" data-tab-target="new">New arrivals</button>
                <button type="button" data-tab-target="stock">Ready to ship</button>
            </div>

            <div class="cx-tab-panel is-active" data-tab-panel="featured" data-tab-scope="home-products">
                <div class="cx-product-grid">
                    <c:forEach var="product" items="${products}" begin="0" end="7">
                        <article class="cx-product-card">
                            <span class="cx-chip"><c:out value="${product.category}" /></span>
                            <a href="${contextPath}/viewProduct?productId=${product.productId}" class="cx-product-card__image">
                                <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                            </a>
                            <h3><c:out value="${product.productName}" /></h3>
                            <p>Rs. <c:out value="${product.price}" /></p>
                        </article>
                    </c:forEach>
                </div>
            </div>

            <div class="cx-tab-panel" data-tab-panel="new" data-tab-scope="home-products">
                <div class="cx-product-grid">
                    <c:forEach var="product" items="${products}" begin="0" end="5">
                        <article class="cx-product-card">
                            <span class="cx-chip">New</span>
                            <a href="${contextPath}/viewProduct?productId=${product.productId}" class="cx-product-card__image">
                                <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                            </a>
                            <h3><c:out value="${product.productName}" /></h3>
                            <p><c:out value="${product.category}" /></p>
                        </article>
                    </c:forEach>
                </div>
            </div>

            <div class="cx-tab-panel" data-tab-panel="stock" data-tab-scope="home-products">
                <div class="cx-product-grid">
                    <c:forEach var="product" items="${products}">
                        <c:if test="${product.quantity > 0}">
                            <article class="cx-product-card">
                                <span class="cx-chip">In stock</span>
                                <a href="${contextPath}/viewProduct?productId=${product.productId}" class="cx-product-card__image">
                                    <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                                </a>
                                <h3><c:out value="${product.productName}" /></h3>
                                <p><c:out value="${product.quantity}" /> units available</p>
                            </article>
                        </c:if>
                    </c:forEach>
                </div>
            </div>
        </section>

        <section class="cx-shell cx-section">
            <div class="cx-category-hero">
                <a href="${contextPath}/viewCategory?category=Keyboard" class="cx-category-tile">
                    <span>Collection</span>
                    <strong>Keyboard</strong>
                </a>
                <a href="${contextPath}/viewCategory?category=Mouse" class="cx-category-tile">
                    <span>Collection</span>
                    <strong>Mouse</strong>
                </a>
                <a href="${contextPath}/viewCategory?category=Consoles" class="cx-category-tile">
                    <span>Collection</span>
                    <strong>Controller</strong>
                </a>
                <a href="${contextPath}/viewCategory?category=Monitor" class="cx-category-tile">
                    <span>Collection</span>
                    <strong>Monitor</strong>
                </a>
            </div>
        </section>

        <section class="cx-shell cx-section">
            <div class="cx-gaming-banner">
                <div>
                    <p class="cx-eyebrow">Gaming ecosystem</p>
                    <h2>Everything your setup needs in one catalog.</h2>
                    <p>Pick a category, compare stock, and check out through the existing Corexa cart and order flow.</p>
                    <a href="${contextPath}/viewCategory" class="cx-primary-button">Browse all gear</a>
                </div>
                <div class="cx-banner-stack">
                    <div class="cx-banner-pill">Mechanical keyboards</div>
                    <div class="cx-banner-pill">Precision mice</div>
                    <div class="cx-banner-pill">Console controllers</div>
                    <div class="cx-banner-pill">Headsets and monitors</div>
                </div>
            </div>
        </section>

        <section class="cx-shell cx-section">
            <div class="cx-section-heading">
                <div>
                    <h2>Reasons to buy from Corexa</h2>
                    <p>A cleaner way to shop, compare, and complete your setup.</p>
                </div>
            </div>

            <div class="cx-reasons-grid">
                <article class="cx-reason-card">
                    <strong>Curated catalog</strong>
                    <p>Browse the gear that matters most for your desk and play style.</p>
                </article>
                <article class="cx-reason-card">
                    <strong>Clear checkout</strong>
                    <p>Move from cart to order history in a familiar checkout flow.</p>
                </article>
                <article class="cx-reason-card">
                    <strong>Warranty support</strong>
                    <p>Get help with warranty, returns, and product questions.</p>
                </article>
                <article class="cx-reason-card">
                    <strong>Fast browsing</strong>
                    <p>Compare categories and featured gear without losing your place.</p>
                </article>
                <article class="cx-reason-card">
                    <strong>Stock visibility</strong>
                    <p>Product quantity remains server-rendered from each product model.</p>
                </article>
                <article class="cx-reason-card">
                    <strong>Admin managed</strong>
                    <p>Inventory stays organized so the storefront feels current.</p>
                </article>
            </div>
        </section>
    </main>

    <script src="${contextPath}/assets/js/corexa-ui.js"></script>
</body>
</html>
