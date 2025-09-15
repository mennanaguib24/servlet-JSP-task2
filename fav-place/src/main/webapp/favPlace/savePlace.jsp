<%@ page import="javax.servlet.http.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%

    String favPlace = request.getParameter("favPlace");

    if(favPlace != null && !favPlace.isEmpty()){  
        Cookie cookie = new Cookie("favPlace", favPlace);
        cookie.setMaxAge(30 * 24 * 60 * 60);
        response.addCookie(cookie);
    }

    response.sendRedirect("homePage.jsp");
%>
