<%@ page import="javax.servlet.http.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Homepage</title>
</head>
<body>
    <h2>Welcome to Homepage</h2>
    <%
        String favPlace = null;
        Cookie[] cookies = request.getCookies();
        if(cookies != null){
            for(Cookie c : cookies){
                if(c.getName().equals("favPlace")){
                    favPlace = c.getValue();
                    break;
                }
            }
        }

        if(favPlace != null){
    %>
        <p>Your favorite place is: <b><%= favPlace %></b></p>
    <%
        } else {
    %>
        <p>You haven't set your favorite place yet.</p>
    <%
        }
    %>
</body>
</html>
