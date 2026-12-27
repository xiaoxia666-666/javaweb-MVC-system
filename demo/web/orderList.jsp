<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的订单 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script src="js/jquery-1.10.2.js"></script>
    <style>
        .order-card {
            margin-bottom: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        
        .order-header {
            background-color: #f8f9fa;
            padding: 15px;
            border-bottom: 1px solid #dee2e6;
        }
        
        .order-body {
            padding: 20px;
        }
        
        .order-item {
            padding: 10px 0;
            border-bottom: 1px solid #f1f1f1;
        }
        
        .order-item:last-child {
            border-bottom: none;
        }
        
        .order-footer {
            background-color: #f8f9fa;
            padding: 15px;
            border-top: 1px solid #dee2e6;
        }
        
        .shipping-info {
            background-color: #f9f9f9;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
        }
        
        .timeline {
            position: relative;
            padding-left: 30px;
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            left: 9px;
            top: 8px;
            height: calc(100% - 16px);
            width: 2px;
            background-color: #dee2e6;
        }
        
        .timeline-item {
            position: relative;
            padding-bottom: 20px;
        }
        
        .timeline-item:last-child {
            padding-bottom: 0;
        }
        
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -30px;
            top: 8px;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background-color: #0d6efd;
        }
        
        .timeline-item.active::before {
            background-color: #28a745;
        }
        
        .status-badge {
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 0.85rem;
            font-weight: 500;
        }
        
        .status-paid {
            background-color: #d1e7dd;
            color: #0f5132;
        }
        
        .status-unpaid {
            background-color: #f8d7da;
            color: #842029;
        }
        
        .status-shipped {
            background-color: #cff4fc;
            color: #055160;
        }
        
        .status-completed {
            background-color: #e2e3e5;
            color: #41464b;
        }
        
        .product-img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 4px;
        }
        
        .nav-tabs .nav-link {
            border: none;
            color: #495057;
            padding: 10px 20px;
            border-radius: 0;
            margin-right: 10px;
        }
        
        .nav-tabs .nav-link.active {
            color: #0d6efd;
            border-bottom: 2px solid #0d6efd;
            font-weight: 500;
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
                                <a class="nav-link text-white" href="index">欢迎您：<c:out value="${sessionScope.customer.username}" /></a>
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
                <li class="breadcrumb-item active" aria-current="page">我的订单</li>
            </ol>
        </nav>
    </div>

    <!-- 订单列表内容 -->
    <div class="container my-5">
        <h2 class="mb-4">我的订单</h2>
        
        <!-- 订单分类选项卡 -->
        <ul class="nav nav-tabs mb-4">
            <li class="nav-item">
                <a class="nav-link active" href="#" data-filter="all">全部订单</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#" data-filter="unpaid">待付款</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#" data-filter="paid">待发货</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#" data-filter="shipped">待收货</a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="#" data-filter="completed">已完成</a>
            </li>
        </ul>
        
        <!-- 展示最近的订单，如果有传入特定订单ID，则只显示该订单 -->
        <c:choose>
            <c:when test="${not empty requestScope.orderId}">
                <!-- 显示特定订单详情 -->
                <div class="order-card">
                    <div class="order-header d-flex justify-content-between align-items-center">
                        <div>
                            <span class="fw-bold">订单编号：<c:out value="${requestScope.orderId}" /></span>
                            <span class="ms-3 text-muted">下单时间：<c:out value="${sessionScope.orderTime}" /></span>
                        </div>
                        <div>
                            <span class="status-badge status-paid">已支付</span>
                        </div>
                    </div>
                    <div class="order-body">
                        <!-- 订单详情展示 -->
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <p class="mb-2"><strong>订单时间：</strong><c:out value="${sessionScope.orderTime}" /></p>
                                <p class="mb-2"><strong>支付方式：</strong><c:out value="${sessionScope.paymentMethod}" /></p>
                                <p class="mb-2"><strong>支付时间：</strong><c:out value="${sessionScope.orderTime}" /></p>
                            </div>
                            <div class="col-md-6">
                                <p class="mb-2"><strong>订单状态：</strong>已支付</p>
                                <p class="mb-2"><strong>发货时间：</strong>-</p>
                                <p class="mb-2"><strong>成交时间：</strong>-</p>
                            </div>
                        </div>
                        
                        <!-- 收货信息 -->
                        <div class="shipping-info mb-4">
                            <h5 class="mb-3">收货信息</h5>
                            <p class="mb-2"><strong>收货人：</strong><c:out value="${sessionScope.shippingName}" /></p>
                            <p class="mb-2"><strong>联系电话：</strong><c:out value="${sessionScope.shippingPhone}" /></p>
                            <p class="mb-2"><strong>收货地址：</strong><c:out value="${sessionScope.shippingAddress}" /></p>
                        </div>
                        
                        <!-- 订单进度 -->
                        <div class="mb-4">
                            <h5 class="mb-3">订单进度</h5>
                            <div class="timeline">
                                <div class="timeline-item active">
                                    <div class="timeline-content">
                                        <h6 class="mb-1">订单已支付</h6>
                                        <p class="text-muted mb-0"><c:out value="${sessionScope.orderTime}" /></p>
                                    </div>
                                </div>
                                <div class="timeline-item">
                                    <div class="timeline-content">
                                        <h6 class="mb-1">商家已接单</h6>
                                        <p class="text-muted mb-0">等待商家接单</p>
                                    </div>
                                </div>
                                <div class="timeline-item">
                                    <div class="timeline-content">
                                        <h6 class="mb-1">商品已发货</h6>
                                        <p class="text-muted mb-0">等待商家发货</p>
                                    </div>
                                </div>
                                <div class="timeline-item">
                                    <div class="timeline-content">
                                        <h6 class="mb-1">订单已完成</h6>
                                        <p class="text-muted mb-0">等待收货并确认</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- 商品信息 -->
                        <h5 class="mb-3">商品信息</h5>
                        <div class="order-item row align-items-center">
                            <div class="col-md-2">
                                <img src="images/product1.jpg" class="product-img" alt="商品图片">
                            </div>
                            <div class="col-md-4">
                                <h6 class="mb-1">商品名称</h6>
                                <p class="text-muted mb-0">规格：默认</p>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>¥<c:out value="${sessionScope.totalAmount}" /></span>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>x 1</span>
                            </div>
                            <div class="col-md-2 text-end">
                                <span class="text-danger">¥<c:out value="${sessionScope.totalAmount}" /></span>
                            </div>
                        </div>
                    </div>
                    <div class="order-footer d-flex justify-content-between align-items-center">
                        <div>
                            <span>共1件商品 合计：<span class="text-danger fw-bold">¥<c:out value="${sessionScope.totalAmount}" /></span>（含运费¥0.00）</span>
                        </div>
                        <div>
                            <a href="index" class="btn btn-outline-primary btn-sm me-2">返回首页</a>
                            <a href="orderList" class="btn btn-primary btn-sm">查看全部订单</a>
                        </div>
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <!-- 显示订单列表 -->
                <!-- 示例订单1 -->
                <div class="order-card" data-status="paid">
                    <div class="order-header d-flex justify-content-between align-items-center">
                        <div>
                            <span class="fw-bold">订单编号：OD1665487952123456</span>
                            <span class="ms-3 text-muted">下单时间：2025-06-08 10:25:32</span>
                        </div>
                        <div>
                            <span class="status-badge status-paid">待发货</span>
                        </div>
                    </div>
                    <div class="order-body">
                        <div class="order-item row align-items-center">
                            <div class="col-md-2">
                                <img src="images/product1.jpg" class="product-img" alt="商品图片">
                            </div>
                            <div class="col-md-4">
                                <h6 class="mb-1">时尚休闲男士T恤</h6>
                                <p class="text-muted mb-0">规格：L码/蓝色</p>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>¥89.00</span>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>x 1</span>
                            </div>
                            <div class="col-md-2 text-end">
                                <span class="text-danger">¥89.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="order-footer d-flex justify-content-between align-items-center">
                        <div>
                            <span>共1件商品 合计：<span class="text-danger fw-bold">¥89.00</span>（含运费¥0.00）</span>
                        </div>
                        <div>
                            <button class="btn btn-outline-primary btn-sm me-2">查看详情</button>
                            <button class="btn btn-primary btn-sm">提醒发货</button>
                        </div>
                    </div>
                </div>
                
                <!-- 示例订单2 -->
                <div class="order-card" data-status="unpaid">
                    <div class="order-header d-flex justify-content-between align-items-center">
                        <div>
                            <span class="fw-bold">订单编号：OD1665487939876543</span>
                            <span class="ms-3 text-muted">下单时间：2025-06-07 15:38:42</span>
                        </div>
                        <div>
                            <span class="status-badge status-unpaid">待付款</span>
                        </div>
                    </div>
                    <div class="order-body">
                        <div class="order-item row align-items-center">
                            <div class="col-md-2">
                                <img src="images/product2.jpg" class="product-img" alt="商品图片">
                            </div>
                            <div class="col-md-4">
                                <h6 class="mb-1">智能手表</h6>
                                <p class="text-muted mb-0">规格：黑色</p>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>¥299.00</span>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>x 1</span>
                            </div>
                            <div class="col-md-2 text-end">
                                <span class="text-danger">¥299.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="order-footer d-flex justify-content-between align-items-center">
                        <div>
                            <span>共1件商品 合计：<span class="text-danger fw-bold">¥299.00</span>（含运费¥0.00）</span>
                        </div>
                        <div>
                            <button class="btn btn-outline-secondary btn-sm me-2">取消订单</button>
                            <button class="btn btn-danger btn-sm">去付款</button>
                        </div>
                    </div>
                </div>
                
                <!-- 示例订单3 -->
                <div class="order-card" data-status="shipped">
                    <div class="order-header d-flex justify-content-between align-items-center">
                        <div>
                            <span class="fw-bold">订单编号：OD1665487920651243</span>
                            <span class="ms-3 text-muted">下单时间：2025-06-05 09:15:22</span>
                        </div>
                        <div>
                            <span class="status-badge status-shipped">待收货</span>
                        </div>
                    </div>
                    <div class="order-body">
                        <div class="order-item row align-items-center">
                            <div class="col-md-2">
                                <img src="images/product3.jpg" class="product-img" alt="商品图片">
                            </div>
                            <div class="col-md-4">
                                <h6 class="mb-1">便携式蓝牙音箱</h6>
                                <p class="text-muted mb-0">规格：标准版</p>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>¥199.00</span>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>x 1</span>
                            </div>
                            <div class="col-md-2 text-end">
                                <span class="text-danger">¥199.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="order-footer d-flex justify-content-between align-items-center">
                        <div>
                            <span>共1件商品 合计：<span class="text-danger fw-bold">¥199.00</span>（含运费¥0.00）</span>
                        </div>
                        <div>
                            <button class="btn btn-outline-primary btn-sm me-2">查看物流</button>
                            <button class="btn btn-primary btn-sm">确认收货</button>
                        </div>
                    </div>
                </div>
                
                <!-- 示例订单4 -->
                <div class="order-card" data-status="completed">
                    <div class="order-header d-flex justify-content-between align-items-center">
                        <div>
                            <span class="fw-bold">订单编号：OD1665487905432156</span>
                            <span class="ms-3 text-muted">下单时间：2025-06-01 14:20:18</span>
                        </div>
                        <div>
                            <span class="status-badge status-completed">已完成</span>
                        </div>
                    </div>
                    <div class="order-body">
                        <div class="order-item row align-items-center">
                            <div class="col-md-2">
                                <img src="images/product4.jpg" class="product-img" alt="商品图片">
                            </div>
                            <div class="col-md-4">
                                <h6 class="mb-1">无线充电器</h6>
                                <p class="text-muted mb-0">规格：白色</p>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>¥129.00</span>
                            </div>
                            <div class="col-md-2 text-center">
                                <span>x 1</span>
                            </div>
                            <div class="col-md-2 text-end">
                                <span class="text-danger">¥129.00</span>
                            </div>
                        </div>
                    </div>
                    <div class="order-footer d-flex justify-content-between align-items-center">
                        <div>
                            <span>共1件商品 合计：<span class="text-danger fw-bold">¥129.00</span>（含运费¥0.00）</span>
                        </div>
                        <div>
                            <button class="btn btn-outline-primary btn-sm me-2">查看详情</button>
                            <button class="btn btn-primary btn-sm">再次购买</button>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- 页脚 -->
    <footer class="bg-light p-5">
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
    <script>
        // 订单过滤功能
        document.querySelectorAll('.nav-link').forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                
                // 移除所有选项卡的活跃状态
                document.querySelectorAll('.nav-link').forEach(item => {
                    item.classList.remove('active');
                });
                
                // 添加当前选项卡的活跃状态
                this.classList.add('active');
                
                // 获取过滤条件
                const filter = this.getAttribute('data-filter');
                
                // 显示或隐藏订单卡片
                document.querySelectorAll('.order-card').forEach(card => {
                    if (filter === 'all' || card.getAttribute('data-status') === filter) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });
        
        // 查看详情按钮点击事件
        document.querySelectorAll('.btn-outline-primary').forEach(btn => {
            btn.addEventListener('click', function() {
                // 获取订单ID
                const orderId = this.closest('.order-card').querySelector('.fw-bold').textContent.split('：')[1];
                // 跳转到订单详情页
                window.location.href = `orderDetail?id=${orderId}`;
            });
        });
        
        // 去付款按钮点击事件
        document.querySelectorAll('.btn-danger').forEach(btn => {
            btn.addEventListener('click', function() {
                // 获取订单ID
                const orderId = this.closest('.order-card').querySelector('.fw-bold').textContent.split('：')[1];
                // 跳转到支付页面
                window.location.href = `payment?orderId=${orderId}`;
            });
        });
    </script>
</body>
</html> 