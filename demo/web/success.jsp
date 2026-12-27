<%--
  Created by IntelliJ IDEA.
  User: Lenovo
  Date: 2025/5/20
  Time: 19:26
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录成功</title>
</head>
<body>
<h1>登录成功！</h1>
<p>用户名: <%= request.getParameter("username") %></p>
<p>密码: <%= request.getParameter("pass") %></p>
</body>
</html>