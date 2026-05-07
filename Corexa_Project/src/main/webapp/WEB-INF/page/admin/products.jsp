<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<c:set var="contextPath" value="${pageContext.request.contextPath}" />
<c:set var="lowStockCount" value="0" />
<c:forEach var="metricProduct" items="${products}">
    <c:if test="${metricProduct.quantity <= 5}">
        <c:set var="lowStockCount" value="${lowStockCount + 1}" />
    </c:if>
</c:forEach>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventory | Corexa Admin</title>
    <link rel="shortcut icon" type="image/x-icon" href="${contextPath}/resources/logo/logo.png">
    <link rel="stylesheet" href="${contextPath}/assets/css/corexa.css">
</head>
<body>
    <div class="cx-admin-layout">
        <aside class="cx-admin-sidebar">
            <a href="${contextPath}/adminDashboard" class="cx-admin-brand" aria-label="Corexa admin dashboard">
                <span>CX</span>
                <div>
                    <strong>Corexa</strong>
                    <small>Admin console</small>
                </div>
            </a>

            <nav class="cx-admin-nav" aria-label="Admin navigation">
                <a href="${contextPath}/adminDashboard">Dashboard <span>D</span></a>
                <a href="${contextPath}/admin/orders">Orders <span>O</span></a>
                <a href="${contextPath}/modifyUsers">Customers <span>C</span></a>
                <a href="${contextPath}/products" class="is-active">Products <span>P</span></a>
            </nav>

            <form action="${contextPath}/logout" method="post" class="cx-admin-logout">
                <button type="submit">Logout <span>-></span></button>
            </form>
        </aside>

        <main class="cx-admin-main">
            <header class="cx-admin-topbar">
                <div>
                    <strong>Inventory</strong>
                    <span>Signed in as <c:out value="${sessionScope.username}" default="Admin" /></span>
                </div>
                <div class="cx-admin-actions">
                    <button type="button" class="cx-secondary-button" data-export-table>Export</button>
                    <button type="button" class="cx-primary-button ${not empty error or not empty productToEdit ? 'is-active' : ''}" data-toggle-target="productFormPanel">Create product</button>
                </div>
            </header>

            <section class="cx-admin-hero">
                <div>
                    <p class="cx-eyebrow">Catalog control</p>
                    <h1>Product inventory</h1>
                    <p>Track product details, stock, categories, and pricing.</p>
                </div>
                <a href="${contextPath}/viewCategory" class="cx-secondary-button">View storefront</a>
            </section>

            <c:if test="${not empty error}">
                <div class="cx-form-alert"><c:out value="${error}" /></div>
            </c:if>
            <c:if test="${not empty success}">
                <div class="cx-form-alert cx-form-alert--success"><c:out value="${success}" /></div>
            </c:if>

            <section class="cx-metrics" aria-label="Inventory metrics">
                <article class="cx-metric">
                    <span>Total products</span>
                    <strong>${fn:length(products)}</strong>
                </article>
                <article class="cx-metric">
                    <span>Low stock</span>
                    <strong><c:out value="${lowStockCount}" /></strong>
                </article>
                <article class="cx-metric">
                    <span>Categories</span>
                    <strong>8</strong>
                </article>
                <article class="cx-metric">
                    <span>Visible rows</span>
                    <strong>${fn:length(products)}</strong>
                </article>
            </section>

            <section id="productFormPanel" class="cx-admin-panel ${not empty error or not empty productToEdit ? 'is-open' : ''}">
                <form action="${contextPath}/products" method="post" enctype="multipart/form-data" class="cx-admin-form">
                    <input type="hidden" name="action" value="${not empty productToEdit ? 'update' : 'add'}">
                    <c:if test="${not empty productToEdit}">
                        <input type="hidden" name="productId" value="${productToEdit.productId}">
                    </c:if>

                    <div class="cx-section-heading">
                        <div>
                            <h2>${not empty productToEdit ? 'Edit product' : 'Create product'}</h2>
                            <p>Update product details, pricing, stock, and images.</p>
                        </div>
                    </div>

                    <div class="cx-admin-form-grid">
                        <div class="cx-form-field">
                            <label for="productName">Product name</label>
                            <input type="text" id="productName" name="productName" value="${fn:escapeXml(not empty productToEdit ? productToEdit.productName : productName)}" required>
                        </div>

                        <div class="cx-form-field">
                            <label for="category">Category</label>
                            <select id="category" name="category" required>
                                <option value="">Select category</option>
                                <option value="Keyboard" ${(not empty productToEdit && productToEdit.category == 'Keyboard') || category == 'Keyboard' ? 'selected' : ''}>Keyboard</option>
                                <option value="Mouse" ${(not empty productToEdit && productToEdit.category == 'Mouse') || category == 'Mouse' ? 'selected' : ''}>Mouse</option>
                                <option value="Headset" ${(not empty productToEdit && productToEdit.category == 'Headset') || category == 'Headset' ? 'selected' : ''}>Headset</option>
                                <option value="CPU/GPU" ${(not empty productToEdit && productToEdit.category == 'CPU/GPU') || category == 'CPU/GPU' ? 'selected' : ''}>CPU/GPU</option>
                                <option value="Consoles" ${(not empty productToEdit && productToEdit.category == 'Consoles') || category == 'Consoles' ? 'selected' : ''}>Consoles</option>
                                <option value="Monitor" ${(not empty productToEdit && productToEdit.category == 'Monitor') || category == 'Monitor' ? 'selected' : ''}>Monitor</option>
                                <option value="Storage" ${(not empty productToEdit && productToEdit.category == 'Storage') || category == 'Storage' ? 'selected' : ''}>Storage</option>
                                <option value="Other" ${(not empty productToEdit && productToEdit.category == 'Other') || category == 'Other' ? 'selected' : ''}>Other</option>
                            </select>
                        </div>

                        <div class="cx-form-field">
                            <label for="price">Price (Rs.)</label>
                            <input type="number" id="price" name="price" step="5" min="0" value="${fn:escapeXml(not empty productToEdit ? productToEdit.price : price)}" required>
                        </div>

                        <div class="cx-form-field">
                            <label for="quantity">Stock quantity</label>
                            <input type="number" id="quantity" name="quantity" min="0" value="${fn:escapeXml(not empty productToEdit ? productToEdit.quantity : quantity)}" required>
                        </div>
                    </div>

                    <div class="cx-form-field">
                        <label for="description">Description</label>
                        <textarea id="description" name="description" rows="4" required><c:out value="${not empty productToEdit ? productToEdit.description : description}" /></textarea>
                    </div>

                    <div class="cx-form-field">
                        <label for="productImage">Product image</label>
                        <input type="file" id="productImage" name="productImage" accept="image/*" ${empty productToEdit ? 'required' : ''}>
                        <c:if test="${not empty productToEdit}">
                            <div class="cx-current-image">
                                <span>Current image</span>
                                <img src="${contextPath}/resources/product/${fn:escapeXml(productToEdit.productImage)}" alt="${fn:escapeXml(productToEdit.productName)}">
                            </div>
                        </c:if>
                    </div>

                    <div class="cx-form-actions">
                        <button type="button" class="cx-secondary-button" data-toggle-target="productFormPanel">Cancel</button>
                        <button type="submit" class="cx-primary-button">${not empty productToEdit ? 'Update product' : 'Add product'}</button>
                    </div>
                </form>
            </section>

            <section class="cx-inventory-card">
                <div class="cx-table-toolbar">
                    <div>
                        <strong>Products</strong>
                        <span>${fn:length(products)} records</span>
                    </div>

                    <div class="cx-table-filters">
                        <input type="search" class="cx-search-input" data-product-search placeholder="Search products">
                        <select class="cx-search-input" data-product-category-filter aria-label="Filter by category">
                            <option value="">All categories</option>
                            <option value="Keyboard">Keyboard</option>
                            <option value="Mouse">Mouse</option>
                            <option value="Headset">Headset</option>
                            <option value="CPU/GPU">CPU/GPU</option>
                            <option value="Consoles">Consoles</option>
                            <option value="Monitor">Monitor</option>
                            <option value="Storage">Storage</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="cx-table-wrap">
                    <table class="cx-inventory-table" data-export-source>
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Description</th>
                                <th>Price</th>
                                <th>Stock</th>
                                <th>Category</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="product" items="${products}">
                                <tr data-product-row data-name="${fn:escapeXml(product.productName)}" data-category="${fn:escapeXml(product.category)}">
                                    <td>
                                        <div class="cx-inventory-product">
                                            <img src="${contextPath}/resources/product/${fn:escapeXml(product.productImage)}" alt="${fn:escapeXml(product.productName)}">
                                            <div>
                                                <strong><c:out value="${product.productName}" /></strong>
                                                <span>ID: <c:out value="${product.productId}" /></span>
                                            </div>
                                        </div>
                                    </td>
                                    <td class="cx-description-cell"><c:out value="${product.description}" /></td>
                                    <td>Rs. <c:out value="${product.price}" /></td>
                                    <td><c:out value="${product.quantity}" /></td>
                                    <td><span class="cx-chip"><c:out value="${product.category}" /></span></td>
                                    <td>
                                        <span class="cx-status-pill ${product.quantity <= 5 ? 'is-low' : ''}">
                                            ${product.quantity <= 5 ? 'Low stock' : 'Active'}
                                        </span>
                                    </td>
                                    <td>
                                        <div class="cx-row-actions">
                                            <a href="${contextPath}/products?action=edit&id=${product.productId}" class="cx-action-link">Edit</a>
                                            <a href="${contextPath}/products?action=delete&id=${product.productId}" class="cx-danger-link" data-confirm="Delete ${fn:escapeXml(product.productName)}? This action cannot be undone.">Delete</a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>

                            <c:if test="${empty products}">
                                <tr>
                                    <td colspan="7" class="cx-admin-empty">No products found. Create a product to populate inventory.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </section>
        </main>
    </div>

    <script src="${contextPath}/assets/js/corexa-ui.js"></script>
</body>
</html>
