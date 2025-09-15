<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>Order Food</title>
</head>
<body>
    <h2>Order Food</h2>
    <form action="addOrder.jsp" method="post">
        Food Name: <input type="text" name="food" required>
        <input type="submit" value="Add Order">
    </form>
    <br>
    <a href="allOrders.jsp">View All Orders</a>
</body>
</html>
