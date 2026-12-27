<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>欢迎光临小夏商店</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Arial', sans-serif;
        }
        
        /* 导航栏优化 */
        .navbar {
            box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
            backdrop-filter: blur(10px);
        }
        
        .navbar-brand {
            font-size: 1.5rem !important;
            font-weight: 700 !important;
            background: linear-gradient(45deg, #ff4e50, #f9d423);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .cart-badge {
            background: linear-gradient(135deg, #ff4e50, #f9d423) !important;
            border-radius: 50%;
            padding: 0.3em 0.6em;
            font-size: 0.75rem;
            font-weight: 600;
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }
        
        .search-form {
            margin-left: auto;
            margin-right: 1rem;
        }
        
        .search-input {
            border-radius: 25px;
            border: none;
            padding: 8px 15px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }
        
        .search-input:focus {
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
        }
        
        .search-btn {
            border-radius: 25px;
            padding: 8px 20px;
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            border: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .search-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 78, 80, 0.3);
        }
        
        /* 主要内容区域 */
        .main-container {
            padding-top: 2rem;
            padding-bottom: 3rem;
        }
        
        /* 商品卡片优化 */
        .product-card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            height: 100%;
            display: flex;
            flex-direction: column;
            background: white;
            position: relative;
        }
        
        .product-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }
        
        .product-image {
            width: 100%;
            height: 250px;
            object-fit: cover;
            transition: all 0.3s ease;
        }
        
        .product-card:hover .product-image {
            transform: scale(1.05);
        }
        
        .card-body {
            flex: 1;
            display: flex;
            flex-direction: column;
            padding: 1.5rem;
        }
        
        .product-title {
            font-weight: 600;
            color: #333;
            margin-bottom: 1rem;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        
        .product-title:hover {
            color: #ff4e50;
            text-decoration: none;
        }
        
        .price-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
        
        .price {
            font-size: 1.3rem;
            font-weight: 700;
            color: #ff4e50;
        }
        
        .stock-info {
            color: #6c757d;
            font-size: 0.9rem;
        }
        
        .btn-group {
            margin-top: auto;
            gap: 0.5rem;
        }
        
        .btn-detail {
            background: transparent;
            border: 2px solid #ff4e50;
            color: #ff4e50;
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        
        .btn-detail:hover {
            background: #ff4e50;
            color: white;
            transform: translateY(-2px);
            text-decoration: none;
        }
        
        .btn-cart {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            border: none;
            color: white;
            border-radius: 25px;
            padding: 8px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        
        .btn-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 78, 80, 0.3);
            color: white;
            text-decoration: none;
        }
        
        /* 特色标签 */
        .product-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            color: white;
            padding: 0.25rem 0.75rem;
            border-radius: 15px;
            font-size: 0.75rem;
            font-weight: 600;
            z-index: 2;
        }
        
        /* 页脚优化 */
        .footer {
            background: linear-gradient(135deg, #2c3e50, #34495e);
            color: white;
            padding: 3rem 0 1rem;
            margin-top: 3rem;
        }
        
        .footer h5 {
            color: #f9d423;
            font-weight: 600;
            margin-bottom: 1rem;
        }
        
        .footer p {
            color: #bdc3c7;
            margin-bottom: 0.5rem;
            transition: color 0.3s ease;
            cursor: pointer;
        }
        
        .footer p:hover {
            color: white;
        }
        
        .footer-qr {
            text-align: center;
            margin-top: 2rem;
        }
        
        .footer-qr img {
            max-width: 120px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        /* 响应式优化 */
        @media (max-width: 768px) {
            .search-form {
                margin: 1rem 0;
                width: 100%;
            }
            
            .navbar-nav {
                text-align: center;
                margin-top: 1rem;
            }
            
            .product-image {
                height: 200px;
            }
            
            .btn-group {
                flex-direction: column;
            }
        }
        
        /* 加载动画 */
        .product-card {
            opacity: 0;
            transform: translateY(30px);
            animation: fadeInUp 0.6s ease forwards;
        }
        
        .product-card:nth-child(1) { animation-delay: 0.1s; }
        .product-card:nth-child(2) { animation-delay: 0.2s; }
        .product-card:nth-child(3) { animation-delay: 0.3s; }
        .product-card:nth-child(4) { animation-delay: 0.4s; }
        .product-card:nth-child(5) { animation-delay: 0.5s; }
        .product-card:nth-child(6) { animation-delay: 0.6s; }
        
        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>

<!-- 导航栏 -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
    <div class="container-fluid">
        <a class="navbar-brand" href="index">🏪 小夏商店</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- 搜索表单 -->
            <form class="d-flex search-form" action="index" method="get">
                <input type="text" 
                       name="keywords" 
                       class="form-control search-input me-2" 
                       placeholder="搜索您想要的商品..." 
                       value="${param.keywords}">
                <button class="btn btn-danger search-btn" type="submit">搜索</button>
            </form>
            
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${sessionScope.customer==null}">
                        <li class="nav-item">
                            <a class="nav-link text-white" href="login">
                                <i class="fas fa-sign-in-alt me-1"></i>登录
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="reg">
                                <i class="fas fa-user-plus me-1"></i>注册
                            </a>
                        </li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="index">
                                <i class="fas fa-user me-1"></i>欢迎您：${sessionScope.customer.username}
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="logout">
                                <i class="fas fa-sign-out-alt me-1"></i>退出
                            </a>
                        </li>
                    </c:otherwise>
                </c:choose>
                
                <li class="nav-item">
                    <a class="nav-link text-white position-relative" href="ShoppingCart">
                        <i class="fas fa-shopping-cart me-1"></i>购物车
                        <span class="cart-badge">
                            <c:choose>
                                <c:when test="${sessionScope.cart==null}">0</c:when>
                                <c:otherwise>${sessionScope.cart.size()}</c:otherwise>
                            </c:choose>
                        </span>
                    </a>
                </li>
                
                <li class="nav-item">
                    <a class="nav-link text-white" href="infoCenter">
                        <i class="fas fa-user-cog me-1"></i>个人中心
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- 主要内容 -->
<div class="container main-container" style="margin-top: 80px;">
    <c:if test="${not empty param.keywords}">
        <div class="alert alert-info alert-dismissible fade show" role="alert">
            <i class="fas fa-search me-2"></i>
            搜索关键词："<strong>${param.keywords}</strong>" 的结果：
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    
    <div class="row g-4">
        <c:forEach items="${spList}" var="rs" varStatus="status">
            <div class="col-xl-3 col-lg-4 col-md-6 col-sm-6">
                <div class="product-card">
                    <c:if test="${rs.stock < 10}">
                        <div class="product-badge">库存不足</div>
                    </c:if>
                    
                    <a href="productDetail?id=${rs.id}">
                        <img src="images/${rs.imgUrl}" 
                             class="product-image" 
                             alt="${rs.keywords}"
                             loading="lazy">
                    </a>
                    
                    <div class="card-body">
                        <h6 class="card-title">
                            <a href="productDetail?id=${rs.id}" class="product-title">
                                ${rs.keywords}
                            </a>
                        </h6>
                        
                        <div class="price-info">
                            <div class="price">¥${rs.in_price}</div>
                            <div class="stock-info">
                                <i class="fas fa-box me-1"></i>库存：${rs.stock}
                            </div>
                        </div>
                        
                        <div class="d-flex btn-group">
                            <a class="btn btn-detail flex-fill" href="productDetail?id=${rs.id}">
                                <i class="fas fa-eye me-1"></i>详情
                            </a>
                            <a class="btn btn-cart flex-fill" href="session?id=${rs.id}">
                                <i class="fas fa-cart-plus me-1"></i>加购
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
        
        <c:if test="${empty spList}">
            <div class="col-12">
                <div class="text-center py-5">
                    <i class="fas fa-search fa-3x text-muted mb-3"></i>
                    <h4 class="text-muted">没有找到相关商品</h4>
                    <p class="text-muted">请尝试其他关键词或浏览全部商品</p>
                    <a href="index" class="btn btn-primary">返回首页</a>
                </div>
            </div>
        </c:if>
    </div>
</div>

<!-- 页脚 -->
<footer class="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-3">
                <h5><i class="fas fa-info-circle me-2"></i>关于我们</h5>
                <p><i class="fas fa-building me-2"></i>公司简介</p>
                <p><i class="fas fa-leaf me-2"></i>可持续发展</p>
                <p><i class="fas fa-handshake me-2"></i>企业文化</p>
            </div>
            <div class="col-md-3">
                <h5><i class="fas fa-headset me-2"></i>服务支持</h5>
                <p><i class="fas fa-tools me-2"></i>技术支持</p>
                <p><i class="fas fa-shield-alt me-2"></i>信任中心</p>
                <p><i class="fas fa-question-circle me-2"></i>常见问题</p>
            </div>
            <div class="col-md-3">
                <h5><i class="fas fa-users me-2"></i>合作机会</h5>
                <p><i class="fas fa-user-tie me-2"></i>招贤纳士</p>
                <p><i class="fas fa-truck me-2"></i>供应商合作</p>
                <p><i class="fas fa-store me-2"></i>商家入驻</p>
            </div>
            <div class="col-md-3">
                <h5><i class="fas fa-qrcode me-2"></i>联系我们</h5>
                <div class="footer-qr">
                    <img src="images/contact.png" class="img-fluid mb-2" alt="联系二维码">
                    <p><small>扫码添加微信</small></p>
                </div>
            </div>
        </div>
        <hr class="my-4">
        <div class="text-center">
            <p><small>© 2025 小夏商店 版权所有 | 让购物更简单 更快乐</small></p>
        </div>
    </div>
</footer>

<script src="js/jquery-1.10.2.js"></script>
<script src="js/bootstrap.min.js"></script>
<script>
    $(document).ready(function() {
        // 搜索框增强
        $('.search-input').on('focus', function() {
            $(this).parent().addClass('search-focused');
        }).on('blur', function() {
            $(this).parent().removeClass('search-focused');
        });
        
        // 商品卡片悬停效果增强
        $('.product-card').hover(
            function() {
                $(this).find('.btn-group').addClass('show');
            },
            function() {
                $(this).find('.btn-group').removeClass('show');
            }
        );
        
        // 平滑滚动
        $('a[href^="#"]').on('click', function(event) {
            var target = $(this.getAttribute('href'));
            if(target.length) {
                event.preventDefault();
                $('html, body').stop().animate({
                    scrollTop: target.offset().top
                }, 1000);
            }
        });
        
        // 加载更多商品的模拟功能
        $('.load-more').on('click', function() {
            $(this).html('<i class="fas fa-spinner fa-spin me-2"></i>加载中...');
            // 这里可以添加AJAX加载更多商品的功能
        });
        
        // 购物车数量动画
        $('.cart-badge').on('animationend', function() {
            $(this).removeClass('animate');
        });
        
        // 商品图片懒加载优化
        $('img[loading="lazy"]').on('load', function() {
            $(this).addClass('loaded');
        });
    });
</script>
</body>
</html>