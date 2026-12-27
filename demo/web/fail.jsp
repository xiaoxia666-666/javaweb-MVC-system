<%--
  Created by IntelliJ IDEA.
  User: Lenovo
  Date: 2025/5/20
  Time: 19:27
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录失败</title>
</head>
<body>
<h1>登录失败！</h1>
<p>错误的用户名: <%= request.getParameter("username") %></p>
<p>错误的密码: <%= request.getParameter("pass") %></p>
</body>
</html>


