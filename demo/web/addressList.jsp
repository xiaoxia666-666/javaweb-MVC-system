<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的收货地址 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.css">
    <style>
        .address-card {
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 20px;
            position: relative;
        }
        .address-card.default {
            border: 2px solid #ff4d4f;
        }
        .default-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background-color: #ff4d4f;
            color: white;
            padding: 3px 8px;
            border-radius: 10px;
            font-size: 12px;
        }
        .address-info {
            padding: 20px;
        }
        .address-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        .btn-add-address {
            border-radius: 50px;
            padding: 8px 20px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand fs-4 fw-bold text-white" href="index">小夏商店</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <c:choose>
                        <c:when test="${sessionScope.customer==null}">
                            <li class="nav-item">
                                <a class="nav-link text-white" href="login">登录</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="reg">注册</a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="index">欢迎您：${sessionScope.customer.username}</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="logout">退出</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                    <li>
                        <a class="nav-link text-white" href="ShoppingCart">
                            我的购物车
                            <span class="badge" style="background-color: red; border-radius: 50%; padding: 0.2em 0.6em; margin-left: 0.5em; color: white;">
                                <c:choose>
                                    <c:when test="${sessionScope.cart==null}">
                                        0
                                    </c:when>
                                    <c:otherwise>
                                        ${sessionScope.cart.size()}
                                    </c:otherwise>
                                </c:choose>
                            </span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="infoCenter">个人中心</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 面包屑导航 -->
    <div class="container mt-3">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index">首页</a></li>
                <li class="breadcrumb-item"><a href="infoCenter">个人中心</a></li>
                <li class="breadcrumb-item active" aria-current="page">收货地址</li>
            </ol>
        </nav>
    </div>

    <!-- 地址列表内容 -->
    <div class="container my-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>我的收货地址</h3>
            <a href="${pageContext.request.contextPath}/address/add" class="btn btn-danger btn-add-address">
                <i class="bi bi-plus-circle me-2"></i>新增收货地址
            </a>
        </div>

        <!-- 显示错误/成功消息 -->
        <c:if test="${not empty error}">
            <div class="alert alert-danger" role="alert">
                ${error}
            </div>
        </c:if>
        <c:if test="${not empty success}">
            <div class="alert alert-success" role="alert">
                ${success}
            </div>
        </c:if>

        <!-- 地址列表 -->
        <div class="row">
            <c:choose>
                <c:when test="${not empty addressList}">
                    <c:forEach items="${addressList}" var="address">
                        <div class="col-md-6">
                            <div class="card address-card ${address.isDefault == '1' ? 'default' : ''}">
                                <c:if test="${address.isDefault == '1'}">
                                    <span class="default-badge">默认地址</span>
                                </c:if>
                                <div class="address-info">
                                    <h5>${sessionScope.customer.realname}</h5>
                                    <p class="mb-1">${address.detail}</p>
                                    <p class="text-muted mb-0">${sessionScope.customer.tel}</p>
                                    
                                    <div class="address-actions">
                                        <a href="${pageContext.request.contextPath}/address/edit?id=${address.id}" class="btn btn-sm btn-outline-primary">编辑</a>
                                        <c:if test="${address.isDefault != '1'}">
                                            <a href="${pageContext.request.contextPath}/address/default?id=${address.id}" class="btn btn-sm btn-outline-success">设为默认</a>
                                        </c:if>
                                        <a href="${pageContext.request.contextPath}/address/delete?id=${address.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('确定要删除这个地址吗？')">删除</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="col-12 text-center py-5">
                        <div class="card p-5">
                            <i class="bi bi-geo-alt fs-1 text-muted mb-3"></i>
                            <h5 class="text-muted">您还没有添加收货地址</h5>
                            <p class="text-muted">添加地址以便我们更快地为您发货</p>
                            <div class="mt-3">
                                <a href="${pageContext.request.contextPath}/address/add" class="btn btn-danger">添加新地址</a>
                            </div>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- 页脚 -->
    <footer class="bg-light p-5 mt-5">
        <div class="container text-center">
            <div class="row">
                <div class="col-md-4">
                    <h5 class="fw-bold">关于我们</h5>
                    <p>公司简介</p>
                    <p>可持续发展</p>
                </div>
                <div class="col-md-4">
                    <h5 class="fw-bold">服务支持</h5>
                    <p>技术支持</p>
                    <p>信任中心</p>
                </div>
                <div class="col-md-4">
                    <h5 class="fw-bold">合作机会</h5>
                    <p>招贤纳士</p>
                    <p>供应商合作</p>
                </div>
                <div class="col-md-12">
                    <h5 class="fw-bold">扫码微信联系</h5>
                    <img src="images/contact.png" class="img-fluid" alt="二维码">
                    <p><small>© 2025 小夏商店 版权所有</small></p>
                </div>
            </div>
        </div>
    </footer>

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html> 