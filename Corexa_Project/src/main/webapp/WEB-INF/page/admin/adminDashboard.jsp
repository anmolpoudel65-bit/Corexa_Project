<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Inventory Matrix | Precision Admin</title>
    <link rel="stylesheet" href="${ctx}/assets/css/corexa.css">
</head>
<body class="admin-page">

<aside class="admin-sidebar">
    <a href="${ctx}/admin/dashboard" class="admin-logo">
        <span>⌁</span>
        <strong>Precision Admin</strong>
        <small>Management Suite</small>
    </a>

    <nav class="admin-nav">
        <a href="${ctx}/admin/dashboard">Dashboard</a>
        <a href="${ctx}/admin/users">User Management</a>
        <a href="${ctx}/admin/products" class="active">Product Inventory</a>
        <a href="${ctx}/admin/orders">Orders</a>
        <a href="${ctx}/admin/analytics">Analytics</a>
    </nav>

    <div class="admin-bottom">
        <a href="${ctx}/admin/help">Help Center</a>
        <a href="${ctx}/logout">Logout</a>
    </div>
</aside>

<main class="admin-main">
    <header class="admin-topbar">
        <form action="${ctx}/admin/products" method="get" class="admin-search">
            <input type="search" name="keyword" value="${param.keyword}" placeholder="Quick search inventory...">
        </form>

        <div class="admin-actions">
            <a href="${ctx}/admin/products/new" class="admin-create-btn">+ Create New</a>
        </div>
    </header>

    <section class="inventory-header">
        <div>
            <h1>Inventory Matrix</h1>
            <p>Manage and monitor your global product catalog.</p>
        </div>

        <div class="inventory-controls">
            <a href="${ctx}/admin/products/filter" class="outline-btn">Advanced Filters</a>
            <a href="${ctx}/admin/products/export" class="outline-btn">Export CSV</a>
        </div>
    </section>

    <section class="stats-row">
        <article>
            <span>▣</span>
            <p>Total SKUs</p>
            <strong>${totalSkus}</strong>
        </article>

        <article>
            <span>⚠</span>
            <p>Low Stock</p>
            <strong>${lowStockCount}</strong>
        </article>

        <article>
            <span>↗</span>
            <p>Active Items</p>
            <strong>${activePercentage}%</strong>
        </article>

        <article>
            <span>◆</span>
            <p>Categories</p>
            <strong>${categoryCount}</strong>
        </article>
    </section>

    <section class="inventory-table-card">
        <div class="table-toolbar">
            <div class="admin-tabs">
                <a class="active" href="${ctx}/admin/products">All Products</a>
                <a href="${ctx}/admin/products?status=published">Published</a>
                <a href="${ctx}/admin/products?status=draft">Drafts</a>
            </div>

            <p>Showing ${pageStart}-${pageEnd} of ${totalSkus}</p>
        </div>

        <table class="inventory-table">
            <thead>
            <tr>
                <th>Product</th>
                <th>SKU</th>
                <th>Category</th>
                <th>Price</th>
                <th>Stock Level</th>
                <th>Status</th>
                <th></th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="product" items="${products}">
                <tr>
                    <td>
                        <div class="table-product">
                            <img src="${ctx}/assets/images/${product.image}" alt="${product.name}">
                            <div>
                                <strong>${product.name}</strong>
                                <span>${product.variant}</span>
                            </div>
                        </div>
                    </td>

                    <td>${product.sku}</td>

                    <td>
                        <span class="category-pill">${product.category}</span>
                    </td>

                    <td>$${product.price}</td>

                    <td>
                        <div class="stock-cell">
                            <strong>${product.stock} units</strong>
                            <span>${product.stockLabel}</span>
                            <div class="stock-bar">
                                <i style="width:${product.stockPercent}%"></i>
                            </div>
                        </div>
                    </td>

                    <td>
                        <span class="status-pill ${product.status}">
                            ${product.status}
                        </span>
                    </td>

                    <td>
                        <a href="${ctx}/admin/products/edit/${product.id}" class="row-menu">⋮</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </section>

    <section class="admin-lower-grid">
        <article class="reorder-card">
            <h2>Smart Re-ordering Active</h2>
            <p>Items likely to stock-out soon are ready for review.</p>
            <a href="${ctx}/admin/orders/batch">View Batch Order</a>
        </article>

        <article class="performer-card">
            <p>Top Performer</p>
            <h2>${topProduct.name}</h2>
            <strong>+${topProduct.growth}%</strong>
            <span>Growth this week</span>
        </article>
    </section>
</main>

<script src="${ctx}/assets/js/corexa-ui.js"></script>
</body>
</html>