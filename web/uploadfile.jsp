<%-- 
    Document   : uploadfile
    Created on : Jul 1, 2026, 8:26:30 AM
    Author     : user-pc
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Example of File Upload</title>
    </head>
    <body>
        File: <br /><!-- comment -->
        <form action="UploadFileController" method="post" enctype="multipart/form-data">
            <input type="file" name="fileToBeUploaded" size="50" />
        </form>
    </body>
</html>
