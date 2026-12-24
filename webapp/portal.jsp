<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map,java.util.Locale,com.restaurant.DBConnect.HTMLUtility" %>
<%
int roleId = (Integer) request.getAttribute("roleId");
Map<String, Object> company = (Map<String, Object>) request.getAttribute("company");
String username = HTMLUtility.escape(String.valueOf(session.getAttribute("username")));
String csrfToken = HTMLUtility.escape((String) request.getAttribute("csrfToken"));
String flash = (String) request.getAttribute("flash");
String flashError = (String) request.getAttribute("flashError");
String roleLabel = roleId == 1 ? "Platform owner" : roleId == 2 ? "Company admin" : roleId == 3 ? "Restaurant staff" : "Customer";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f5f6f2">
    <title><%=roleLabel%> | iKhishi</title>
    <link href="css/portal.css" rel="stylesheet">
</head>
<body class="portal-page">
    <header class="portal-nav">
        <a class="portal-brand" href="portal"><span class="portal-brand-mark">i</span> iKhishi<span>.</span></a>
        <div class="portal-user">
            <div class="portal-user-copy"><strong><%=username%></strong><span><%=roleLabel%></span></div>
            <a class="portal-logout" href="LogoutCtrl">Sign out</a>
        </div>
    </header>

    <main class="portal-main">
        <% if (flash != null) { %>
        <div class="portal-alert portal-alert-success" role="status"><%=HTMLUtility.escape(flash)%></div>
        <% } %>
        <% if (flashError != null) { %>
        <div class="portal-alert portal-alert-error" role="alert"><%=HTMLUtility.escape(flashError)%></div>
        <% } %>

        <% if (roleId == 1) { %>
        <section class="portal-heading">
            <div><span class="portal-eyebrow">PLATFORM OVERVIEW</span><h1>Restaurants, together.</h1>
                <p>Set up restaurant workspaces and give each team its own private home.</p></div>
            <span class="portal-chip">South Africa · ZAR</span>
        </section>
        <section class="portal-card">
            <div class="portal-section-heading"><div><h2>Add a restaurant</h2>
                <p>Create a separate workspace and its first company administrator.</p></div></div>
            <form class="portal-form portal-form-grid" method="post" action="portal">
                <input type="hidden" name="csrfToken" value="<%=csrfToken%>">
                <input type="hidden" name="action" value="createCompany">
                <label>Restaurant name<input name="companyName" maxlength="45" placeholder="e.g. Cape Table Kitchen" required></label>
                <label>Restaurant code<input name="companySlug" maxlength="80" pattern="[a-z0-9]+(-[a-z0-9]+)*" placeholder="cape-table" required><small>Used when staff and customers sign in.</small></label>
                <label>First admin username<input name="ownerUsername" maxlength="45" autocomplete="off" required></label>
                <label>Admin email<input type="email" name="ownerEmail" maxlength="45" required></label>
                <label class="portal-form-wide">Temporary password<input type="password" name="ownerPassword" minlength="10" autocomplete="new-password" required><small>At least 10 characters. The admin can sign in using this restaurant code.</small></label>
                <div class="portal-form-wide"><button class="portal-button" type="submit">Create restaurant <span aria-hidden="true">→</span></button></div>
            </form>
        </section>
        <section class="portal-card">
            <div class="portal-section-heading"><div><h2>Restaurant workspaces</h2><p>Each restaurant manages its own people, menu, stock and orders.</p></div></div>
            <div class="portal-table-scroll"><table class="portal-table"><thead><tr><th>Restaurant</th><th>Restaurant code</th><th>Country</th><th>Currency</th><th>Status</th></tr></thead><tbody>
            <% List<Map<String,Object>> companies = (List<Map<String,Object>>) request.getAttribute("companies");
               if (companies != null && !companies.isEmpty()) { for (Map<String,Object> row : companies) { %>
                <tr><td><strong><%=HTMLUtility.escape(String.valueOf(row.get("cname")))%></strong></td>
                    <td><code><%=HTMLUtility.escape(String.valueOf(row.get("slug")))%></code></td>
                    <td><%=HTMLUtility.escape(String.valueOf(row.get("country")))%></td>
                    <td><%=HTMLUtility.escape(String.valueOf(row.get("currency")))%></td>
                    <td><span class="portal-status"><%=HTMLUtility.escape(String.valueOf(row.get("company_status")))%></span></td></tr>
            <% } } else { %><tr><td colspan="5" class="portal-empty">No restaurants yet. Create the first workspace above.</td></tr><% } %>
            </tbody></table></div>
        </section>

        <% } else if (roleId == 2 || roleId == 3) { %>
        <section class="portal-heading">
            <div><span class="portal-eyebrow"><%=roleId == 2 ? "COMPANY ADMIN" : "TEAM WORKSPACE"%></span>
                <h1><%=HTMLUtility.escape(String.valueOf(company.get("cname")))%></h1>
                <p>One place for your inventory, team and orders.</p></div>
            <span class="portal-chip">South Africa · ZAR</span>
        </section>
        <section class="portal-stat-grid">
            <article class="portal-stat"><span>Inventory items</span><strong><%=company.get("product_count")%></strong><small>Items in your restaurant</small></article>
            <article class="portal-stat portal-stat-warm"><span>Low stock</span><strong><%=company.get("low_stock_count")%></strong><small>Items at or below reorder level</small></article>
            <article class="portal-stat"><span>Team members</span><strong><%=company.get("staff_count")%></strong><small>Restaurant staff accounts</small></article>
            <article class="portal-stat portal-stat-warm"><span>Open orders</span><strong><%=company.get("active_order_count")%></strong><small>Orders still being prepared</small></article>
        </section>

        <% if (roleId == 2) { %>
        <section class="portal-card" id="inventory">
            <div class="portal-section-heading"><div><span class="portal-eyebrow">STOCK CONTROL</span><h2>Add an inventory item</h2>
                <p>Track selling price, available stock and the low-stock reminder.</p></div></div>
            <form class="portal-form portal-form-grid" method="post" action="portal">
                <input type="hidden" name="csrfToken" value="<%=csrfToken%>">
                <input type="hidden" name="action" value="addProduct">
                <label>Item name<input name="productName" maxlength="45" placeholder="e.g. Grilled hake" required></label>
                <label>Price (ZAR)<input type="number" name="price" min="0.01" max="1000000" step="0.01" placeholder="0.00" required></label>
                <label>Stock on hand<input type="number" name="stockQuantity" min="0" max="1000000" step="1" value="0" required></label>
                <label>Stock unit<input name="stockUnit" maxlength="30" value="items" placeholder="items, portions, kg" required></label>
                <label>Low-stock alert at<input type="number" name="lowStockThreshold" min="0" max="1000000" step="1" value="5" required></label>
                <label class="portal-form-wide">Description<textarea name="description" maxlength="225" rows="2" placeholder="A short description for your team and customers"></textarea></label>
                <div class="portal-form-wide"><button class="portal-button" type="submit">Add inventory item <span aria-hidden="true">→</span></button></div>
            </form>
        </section>
        <section class="portal-card" id="team">
            <div class="portal-section-heading"><div><span class="portal-eyebrow">YOUR PEOPLE</span><h2>Add a team member</h2>
                <p>Staff accounts can view stock and move customer orders through service.</p></div></div>
            <form class="portal-form portal-form-grid" method="post" action="portal">
                <input type="hidden" name="csrfToken" value="<%=csrfToken%>">
                <input type="hidden" name="action" value="addStaff">
                <label>Staff name<input name="staffName" maxlength="90" required></label>
                <label>Username<input name="staffUsername" maxlength="45" autocomplete="off" required></label>
                <label>Email<input type="email" name="staffEmail" maxlength="45" required></label>
                <label>Temporary password<input type="password" name="staffPassword" minlength="10" autocomplete="new-password" required></label>
                <div class="portal-form-wide"><button class="portal-button" type="submit">Add staff member <span aria-hidden="true">→</span></button></div>
            </form>
        </section>
        <% } %>

        <section class="portal-card">
            <div class="portal-section-heading"><div><span class="portal-eyebrow"><%=roleId == 3 ? "SERVICE" : "INVENTORY"%></span>
                <h2><%=roleId == 3 ? "Inventory at a glance" : "Your inventory"%></h2></div></div>
            <div class="portal-table-scroll"><table class="portal-table"><thead><tr><th>Item</th><th>Price</th><th>Available</th><th>Stock status</th></tr></thead><tbody>
            <% List<Map<String,Object>> products = (List<Map<String,Object>>) request.getAttribute("products");
               if (products != null && !products.isEmpty()) { for (Map<String,Object> item : products) {
                   int quantity = ((Number)item.get("stock_quantity")).intValue();
                   int threshold = ((Number)item.get("low_stock_threshold")).intValue(); %>
                <tr><td><strong><%=HTMLUtility.escape(String.valueOf(item.get("pname")))%></strong>
                    <% if (item.get("description") != null && !String.valueOf(item.get("description")).isEmpty()) { %><small class="portal-cell-note"><%=HTMLUtility.escape(String.valueOf(item.get("description")))%></small><% } %></td>
                    <td>ZAR <%=String.format(Locale.ROOT, "%.2f", ((Number)item.get("price")).doubleValue())%></td>
                    <td><%=quantity%> <%=HTMLUtility.escape(String.valueOf(item.get("stock_unit")))%></td>
                    <td><span class="<%=quantity <= threshold ? "portal-status portal-status-low" : "portal-status"%>"><%=quantity <= threshold ? "Low stock" : HTMLUtility.escape(String.valueOf(item.get("status")))%></span></td></tr>
                <% if (roleId == 2) { %>
                <tr><td colspan="4"><form method="post" action="portal" class="portal-inventory-edit">
                    <input type="hidden" name="csrfToken" value="<%=csrfToken%>">
                    <input type="hidden" name="action" value="updateProduct"><input type="hidden" name="productId" value="<%=item.get("id")%>">
                    <label>Price (ZAR)<input aria-label="Update price for <%=HTMLUtility.escape(String.valueOf(item.get("pname")))%>" type="number" name="price" min="0.01" max="1000000" step="0.01" value="<%=String.format(Locale.ROOT, "%.2f", ((Number)item.get("price")).doubleValue())%>" required></label>
                    <label>Stock<input aria-label="Update stock for <%=HTMLUtility.escape(String.valueOf(item.get("pname")))%>" type="number" name="stockQuantity" min="0" max="1000000" step="1" value="<%=quantity%>" required></label>
                    <label>Low-stock alert<input aria-label="Update low-stock alert for <%=HTMLUtility.escape(String.valueOf(item.get("pname")))%>" type="number" name="lowStockThreshold" min="0" max="1000000" step="1" value="<%=threshold%>" required></label>
                    <label>Status<select aria-label="Update status for <%=HTMLUtility.escape(String.valueOf(item.get("pname")))%>" name="status"><option <%= "Active".equals(item.get("status")) ? "selected" : "" %>>Active</option><option <%= "Inactive".equals(item.get("status")) ? "selected" : "" %>>Inactive</option></select></label>
                    <button class="portal-button portal-button-small" type="submit">Save inventory</button>
                </form></td></tr>
                <% } %>
            <% } } else { %><tr><td colspan="4" class="portal-empty">No inventory items have been added to this restaurant yet.</td></tr><% } %>
            </tbody></table></div>
        </section>

        <% if (roleId == 2) { %>
        <section class="portal-card">
            <div class="portal-section-heading"><div><span class="portal-eyebrow">TEAM</span><h2>Restaurant staff</h2></div></div>
            <div class="portal-table-scroll"><table class="portal-table"><thead><tr><th>Name</th><th>Username</th><th>Email</th></tr></thead><tbody>
            <% List<Map<String,Object>> staffMembers = (List<Map<String,Object>>) request.getAttribute("staffMembers");
               if (staffMembers != null && !staffMembers.isEmpty()) { for (Map<String,Object> staffMember : staffMembers) { %>
                <tr><td><strong><%=HTMLUtility.escape(String.valueOf(staffMember.get("fname")))%></strong></td>
                    <td><%=HTMLUtility.escape(String.valueOf(staffMember.get("username")))%></td>
                    <td><%=HTMLUtility.escape(String.valueOf(staffMember.get("email")))%></td></tr>
            <% } } else { %><tr><td colspan="3" class="portal-empty">No staff accounts yet.</td></tr><% } %>
            </tbody></table></div>
        </section>
        <% } %>

        <section class="portal-card">
            <div class="portal-section-heading"><div><span class="portal-eyebrow">CUSTOMER ORDERS</span><h2>Recent orders</h2></div></div>
            <div class="portal-table-scroll"><table class="portal-table"><thead><tr>
                <% if (roleId == 2 || roleId == 3) { %><th>Customer</th><% } %>
                <th>Order</th><th>Items</th><th>Total</th><th>Status</th><% if (roleId == 2 || roleId == 3) { %><th>Next step</th><% } %>
            </tr></thead><tbody>
            <% List<Map<String,Object>> orders = (List<Map<String,Object>>) request.getAttribute("orders");
               if (orders != null && !orders.isEmpty()) { for (Map<String,Object> order : orders) {
                   String currentStatus = String.valueOf(order.get("order_status"));
                   String nextStatus = "PAID_TEST".equals(currentStatus) ? "PREPARING"
                           : "PREPARING".equals(currentStatus) ? "READY"
                           : "READY".equals(currentStatus) ? "COMPLETED" : null; %>
                <tr>
                    <% if (roleId == 2 || roleId == 3) { %><td><%=HTMLUtility.escape(String.valueOf(order.get("customer_name")))%></td><% } %>
                    <td><strong><%=HTMLUtility.escape(String.valueOf(order.get("order_number")))%></strong><small class="portal-cell-note"><%=HTMLUtility.escape(String.valueOf(order.get("created_at")))%></small></td>
                    <td><%=HTMLUtility.escape(String.valueOf(order.get("items")))%></td>
                    <td>ZAR <%=String.format(Locale.ROOT, "%.2f", ((Number)order.get("total_amount")).doubleValue())%></td>
                    <td><span class="portal-status"><%=HTMLUtility.escape(currentStatus.replace('_', ' '))%></span></td>
                    <% if (roleId == 2 || roleId == 3) { %>
                    <td><% if (nextStatus != null) { %><form method="post" action="portal" class="portal-inline-form">
                        <input type="hidden" name="csrfToken" value="<%=csrfToken%>">
                        <input type="hidden" name="action" value="advanceOrder"><input type="hidden" name="orderId" value="<%=order.get("id")%>">
                        <input type="hidden" name="nextStatus" value="<%=nextStatus%>"><button class="portal-button portal-button-small" type="submit">Mark <%=nextStatus.toLowerCase(Locale.ROOT)%></button>
                    </form><% } else { %><span class="portal-cell-note">Complete</span><% } %></td><% } %>
                </tr>
            <% } } else { %><tr><td colspan="<%=roleId == 2 || roleId == 3 ? 6 : 5%>" class="portal-empty">Orders placed with this restaurant will appear here.</td></tr><% } %>
            </tbody></table></div>
        </section>

        <% } else { %>
        <section class="portal-heading">
            <div><span class="portal-eyebrow">CUSTOMER MENU</span>
                <h1><%=HTMLUtility.escape(String.valueOf(company.get("cname")))%></h1>
                <p>Choose your items, check quantities and place a test order.</p></div>
            <a class="portal-text-link" href="storefront">Change restaurant</a>
        </section>
        <% String orderNumber = (String) request.getAttribute("orderNumber");
           if (orderNumber != null) { %>
        <section class="portal-alert portal-alert-success" role="status">Your order <strong><%=HTMLUtility.escape(orderNumber)%></strong> is confirmed in test mode.</section>
        <% } %>
        <form method="post" action="portal">
            <input type="hidden" name="csrfToken" value="<%=csrfToken%>">
            <input type="hidden" name="action" value="checkout">
            <section class="portal-product-grid">
                <% List<Map<String,Object>> menu = (List<Map<String,Object>>) request.getAttribute("products");
                   if (menu != null && !menu.isEmpty()) { for (Map<String,Object> item : menu) { %>
                <article class="portal-product-card">
                    <div class="portal-product-mark">i</div><div><span class="portal-eyebrow">MADE FOR YOU</span>
                    <h2><%=HTMLUtility.escape(String.valueOf(item.get("pname")))%></h2>
                    <p><%=HTMLUtility.escape(String.valueOf(item.get("description")))%></p></div>
                    <div class="portal-product-bottom"><strong>ZAR <%=String.format(Locale.ROOT, "%.2f", ((Number)item.get("price")).doubleValue())%></strong>
                    <span><%=item.get("stock_quantity")%> available</span></div>
                    <label class="portal-quantity">Quantity<input type="number" name="quantity_<%=item.get("id")%>" min="0" max="<%=Math.min(50, ((Number)item.get("stock_quantity")).intValue())%>" value="0"></label>
                </article>
                <% } } else { %><div class="portal-card portal-empty">This restaurant has no in-stock menu items right now.</div><% } %>
            </section>
            <% if (menu != null && !menu.isEmpty()) { %>
            <section class="portal-checkout">
                <div><span class="portal-eyebrow">SAFE DEMO CHECKOUT</span><strong>Test mode · No real payment will be taken</strong><small>Prices are in South African rand. VAT is calculated at checkout using this restaurant's setting.</small></div>
                <button class="portal-button" type="submit">Place test order <span aria-hidden="true">→</span></button>
            </section>
            <% } %>
        </form>
        <section class="portal-card">
            <div class="portal-section-heading"><div><span class="portal-eyebrow">YOUR ACTIVITY</span><h2>Order history</h2></div></div>
            <div class="portal-table-scroll"><table class="portal-table"><thead><tr><th>Order</th><th>Items</th><th>Total</th><th>Status</th><th>Placed</th></tr></thead><tbody>
            <% List<Map<String,Object>> customerOrders = (List<Map<String,Object>>) request.getAttribute("orders");
               if (customerOrders != null && !customerOrders.isEmpty()) { for (Map<String,Object> order : customerOrders) { %>
                <tr><td><strong><%=HTMLUtility.escape(String.valueOf(order.get("order_number")))%></strong></td>
                    <td><%=HTMLUtility.escape(String.valueOf(order.get("items")))%></td>
                    <td>ZAR <%=String.format(Locale.ROOT, "%.2f", ((Number)order.get("total_amount")).doubleValue())%></td>
                    <td><span class="portal-status"><%=HTMLUtility.escape(String.valueOf(order.get("order_status")).replace('_', ' '))%></span></td>
                    <td><%=HTMLUtility.escape(String.valueOf(order.get("created_at")))%></td></tr>
            <% } } else { %><tr><td colspan="5" class="portal-empty">Your orders from this restaurant will appear here.</td></tr><% } %>
            </tbody></table></div>
        </section>
        <% } %>
    </main>
    <footer class="portal-footer">iKhishi <span>·</span> Built for South African restaurants</footer>
</body>
</html>
