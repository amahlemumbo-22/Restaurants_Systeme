<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.restaurant.DBConnect.HTMLUtility" %>
<%
String msg = "";
if (request.getAttribute("msg") != null) {
    msg = (String) request.getAttribute("msg");
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f6f5f0">
    <title>Sign in | iKhishi</title>
    <link href="css/login.css" rel="stylesheet">
</head>
<body class="login-page">
    <main class="login-layout">
        <section class="login-story" aria-label="Restaurant management">
            <a class="login-brand" href="index.jsp" aria-label="Restaurant Management home">
                <span class="login-brand-mark">R</span>
                <span>iKhishi<span class="login-brand-dot">.</span></span>
            </a>
            <div class="login-story-copy">
                <span class="login-kicker">RESTAURANT MANAGEMENT, REFINED</span>
                <h1>Make every service a little smoother.</h1>
                <p>Bring your team, tables and orders together in one calm, connected workspace.</p>
            </div>
            <p class="login-story-note">Good food. Great service. All in sync.</p>
        </section>

        <section class="login-panel">
            <div class="login-form-wrap">
                <span class="login-kicker login-kicker-dark">YOUR RESTAURANT, AT A GLANCE</span>
                <h2>Welcome back</h2>
                <p class="login-intro">Sign in to continue to your workspace.</p>

                <% if (!msg.isEmpty()) { %>
                <div class="login-message" role="alert"><%=HTMLUtility.escape(msg)%></div>
                <% } %>

                <form action="LoginCtrl" method="post" class="login-form">
                    <div class="login-field">
                        <label for="companySlug">Restaurant code</label>
                        <input type="text" name="companySlug" id="companySlug" placeholder="Leave blank for platform owner"
                               autocomplete="organization" value="<%=HTMLUtility.escape(request.getParameter("companySlug"))%>">
                        <span class="login-field-hint">Company admins, staff and customers use their restaurant code.</span>
                    </div>
                    <div class="login-field">
                        <label for="username">Username</label>
                        <input type="text" name="username" id="username" placeholder="Enter your username"
                               autocomplete="username" required autofocus>
                    </div>
                    <div class="login-field">
                        <label for="password">Password</label>
                        <input type="password" name="password" id="password" placeholder="Enter your password"
                               autocomplete="current-password" required>
                    </div>
                    <button type="submit" class="login-submit">
                        Sign in <span aria-hidden="true">&rarr;</span>
                    </button>
                </form>

                <a class="login-store-link" href="storefront">Browse restaurants &amp; menus <span aria-hidden="true">&rarr;</span></a>
                <p class="login-help">Need access? Ask your restaurant administrator.</p>
            </div>
            <footer class="login-footer">iKhishi <span>|</span> Built for South African restaurants</footer>
        </section>
    </main>
</body>
</html>
