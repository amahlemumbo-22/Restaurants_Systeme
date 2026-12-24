<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map,com.restaurant.DBConnect.HTMLUtility" %>
<%
List<Map<String,Object>> companies = (List<Map<String,Object>>) request.getAttribute("companies");
String selectedCompany = (String) request.getAttribute("selectedCompany");
String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f5f6f2">
    <title>Customer account | iKhishi</title>
    <link href="css/portal.css" rel="stylesheet">
</head>
<body class="portal-page portal-auth-page">
    <header class="portal-nav">
        <a class="portal-brand" href="storefront"><span class="portal-brand-mark">i</span> iKhishi<span>.</span></a>
        <a class="portal-logout" href="index.jsp">Sign in</a>
    </header>
    <main class="portal-auth-wrap">
        <section class="portal-card portal-auth-card">
            <span class="portal-eyebrow">A SEAT AT THE TABLE</span>
            <h1>Create a customer account</h1>
            <p>Choose your restaurant to browse its menu and track your orders.</p>
            <% if (error != null) { %><div class="portal-alert portal-alert-error" role="alert"><%=HTMLUtility.escape(error)%></div><% } %>
            <form class="portal-form" method="post" action="RegisterCtrl">
                <label>Restaurant
                    <select name="companySlug" required>
                        <option value="">Choose a restaurant</option>
                        <% if (companies != null) { for (Map<String,Object> company : companies) {
                            String slug = String.valueOf(company.get("slug")); %>
                        <option value="<%=HTMLUtility.escape(slug)%>" <%=slug.equals(selectedCompany) ? "selected" : ""%>><%=HTMLUtility.escape(String.valueOf(company.get("cname")))%></option>
                        <% } } %>
                    </select>
                </label>
                <label>Your name<input name="name" maxlength="90" value="<%=HTMLUtility.escape(String.valueOf(request.getAttribute("name") == null ? "" : request.getAttribute("name")))%>" autocomplete="name" required></label>
                <label>Username<input name="username" maxlength="45" minlength="3" value="<%=HTMLUtility.escape(String.valueOf(request.getAttribute("username") == null ? "" : request.getAttribute("username")))%>" autocomplete="username" required></label>
                <label>Email address<input type="email" name="email" maxlength="45" value="<%=HTMLUtility.escape(String.valueOf(request.getAttribute("email") == null ? "" : request.getAttribute("email")))%>" autocomplete="email" required></label>
                <label>Password<input type="password" name="password" minlength="10" autocomplete="new-password" required><small>Use at least 10 characters.</small></label>
                <button class="portal-button" type="submit">Create account <span aria-hidden="true">→</span></button>
            </form>
            <p class="portal-auth-footnote">Already have an account? <a href="index.jsp">Sign in using your restaurant code.</a></p>
        </section>
    </main>
    <footer class="portal-footer">iKhishi <span>·</span> Built for South African restaurants</footer>
</body>
</html>
