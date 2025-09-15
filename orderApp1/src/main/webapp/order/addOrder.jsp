<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
 
    String food = request.getParameter("food");

   
    List<String> orders = (List<String>) session.getAttribute("orders");

    if (orders == null) {
        orders = new ArrayList<>();
    }

    orders.add(food);

    session.setAttribute("orders", orders);
    response.sendRedirect("order.jsp");
%>
