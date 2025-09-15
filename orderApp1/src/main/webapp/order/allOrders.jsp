<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>All Orders</title>
</head>
<body>
    <h2>All Orders</h2>
    <%
        List<String> orders = (List<String>) session.getAttribute("orders");
        if (orders == null || orders.isEmpty()) {
    %>
        <p>No orders yet.</p>
    <%
        } else {
    %>
        <ul>
        <%
            for(String order : orders) {
        %>
            <li><%= order %></li>
        <%
            }
        %>
        </ul>
    <%
        }
    %>
    <br>
    <a href="order.jsp">Add More Orders</a>
</body>
</html>
