<%-- 
    Document   : result
    Created on : Jul 1, 2026, 12:03:08 PM
    Author     : user-pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>File Upload</title>
    </head>
    <body>
        <% 
            String msg = (String) request.getAttribute("message");
            out.println(msg);
        %>
    </body>
</html>
