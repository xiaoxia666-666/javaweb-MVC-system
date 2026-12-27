<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>我的购物车 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Arial', sans-serif;
        }
        
        /* 导航栏样式保持一致 */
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
        }
        
        /* 主要内容区域 */
        .main-container {
            margin-top: 100px;
            padding-bottom: 3rem;
        }
        
        /* 面包屑导航 */
        .breadcrumb {
            background: transparent;
            padding: 0;
            margin-bottom: 2rem;
        }
        
        .breadcrumb-item a {
            color: #ff4e50;
            text-decoration: none;
        }
        
        .breadcrumb-item.active {
            color: #6c757d;
        }
        
        /* 购物车头部 */
        .cart-header {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            color: white;
            padding: 1.5rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 5px 15px rgba(255, 78, 80, 0.2);
        }
        
        .cart-header h2 {
            margin: 0;
            font-weight: 600;
        }
        
        /* 空购物车样式 */
        .cart-empty {
            background: white;
            padding: 3rem 2rem;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            margin: 2rem 0;
        }
        
        .empty-icon {
            font-size: 4rem;
            color: #dee2e6;
            margin-bottom: 1rem;
        }
        
        /* 购物车表格 */
        .cart-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }
        
        .table {
            margin: 0;
        }
        
        .table th {
            background: #f8f9fa;
            border: none;
            padding: 1rem;
            font-weight: 600;
            color: #333;
        }
        
        .table td {
            border: none;
            padding: 1rem;
            vertical-align: middle;
        }
        
        .table tbody tr {
            border-bottom: 1px solid #e9ecef;
            transition: background-color 0.3s ease;
        }
        
        .table tbody tr:hover {
            background-color: #f8f9fa;
        }
        
        /* 商品图片 */
        .product-img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        
        /* 商品名称 */
        .product-name {
            font-weight: 600;
            color: #333;
            max-width: 200px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
            cursor: pointer;
            transition: color 0.3s ease;
        }
        
        .product-name:hover {
            color: #ff4e50;
        }
        
        /* 价格样式 */
        .price {
            font-size: 1.1rem;
            font-weight: 600;
            color: #ff4e50;
        }
        
        /* 数量控制 */
        .quantity-control {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .quantity-btn {
            width: 35px;
            height: 35px;
            border: 2px solid #ff4e50;
            background: white;
            color: #ff4e50;
            border-radius: 50%;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .quantity-btn:hover {
            background: #ff4e50;
            color: white;
        }
        
        .quantity-input {
            width: 60px;
            text-align: center;
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 0.5rem;
            font-weight: 600;
        }
        
        /* 删除按钮 */
        .delete-btn {
            color: #dc3545;
            background: none;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .delete-btn:hover {
            background: #dc3545;
            color: white;
        }
        
        /* 选择框 */
        .form-check-input {
            width: 1.2rem;
            height: 1.2rem;
            border: 2px solid #ff4e50;
        }
        
        .form-check-input:checked {
            background-color: #ff4e50;
            border-color: #ff4e50;
        }
        
        /* 总计区域 */
        .cart-summary {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            position: sticky;
            top: 120px;
        }
        
        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid #e9ecef;
        }
        
        .summary-row:last-child {
            border-bottom: none;
            font-size: 1.2rem;
            font-weight: 600;
            color: #ff4e50;
        }
        
        .checkout-btn {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            border: none;
            color: white;
            padding: 1rem 2rem;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: 600;
            width: 100%;
            margin-top: 1rem;
            transition: all 0.3s ease;
        }
        
        .checkout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(255, 78, 80, 0.3);
            color: white;
        }
        
        .checkout-btn:disabled {
            background: #6c757d;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }
        
        /* 继续购物按钮 */
        .continue-shopping {
            background: transparent;
            border: 2px solid #ff4e50;
            color: #ff4e50;
            padding: 0.75rem 1.5rem;
            border-radius: 25px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            margin-right: 1rem;
        }
        
        .continue-shopping:hover {
            background: #ff4e50;
            color: white;
            text-decoration: none;
        }
        
        /* 响应式设计 */
        @media (max-width: 768px) {
            .table-responsive {
                font-size: 0.875rem;
            }
            
            .product-img {
                width: 60px;
                height: 60px;
            }
            
            .quantity-control {
                flex-direction: column;
                gap: 0.25rem;
            }
            
            .cart-summary {
                position: static;
                margin-top: 2rem;
            }
        }
        
        /* 动画效果 */
        .cart-item {
            opacity: 0;
            transform: translateY(20px);
            animation: fadeInUp 0.5s ease forwards;
        }
        
        .cart-item:nth-child(1) { animation-delay: 0.1s; }
        .cart-item:nth-child(2) { animation-delay: 0.2s; }
        .cart-item:nth-child(3) { animation-delay: 0.3s; }
        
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
            <ul class="navbar-nav ms-auto">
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
<div class="container main-container">
    <!-- 面包屑导航 -->
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item">
                <a href="index"><i class="fas fa-home me-1"></i>首页</a>
            </li>
            <li class="breadcrumb-item active" aria-current="page">
                <i class="fas fa-shopping-cart me-1"></i>购物车
            </li>
        </ol>
    </nav>
    
    <!-- 购物车标题 -->
    <div class="cart-header">
        <h2><i class="fas fa-shopping-cart me-2"></i>我的购物车</h2>
    </div>
    
    <c:choose>
        <c:when test="${sessionScope.cart==null || sessionScope.cart.isEmpty()}">
            <!-- 空购物车 -->
            <div class="cart-empty">
                <div class="empty-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <h3 class="mb-3">您的购物车还是空的！</h3>
                <p class="text-muted mb-4">快去挑选心仪的商品吧</p>
                <a class="btn btn-primary btn-lg" href="index">
                    <i class="fas fa-store me-2"></i>去购物
                </a>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row">
                <div class="col-lg-8">
                    <!-- 购物车商品列表 -->
                    <div class="cart-table">
                        <div class="table-responsive">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th style="width: 50px;">
                                            <input type="checkbox" class="form-check-input" id="checkAll">
                                        </th>
                                        <th style="width: 100px;">商品</th>
                                        <th>商品信息</th>
                                        <th style="width: 120px;">单价</th>
                                        <th style="width: 150px;">数量</th>
                                        <th style="width: 120px;">小计</th>
                                        <th style="width: 80px;">操作</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${sessionScope.cart}" var="item" varStatus="status">
                                        <tr class="cart-item">
                                            <td>
                                                <input type="checkbox" class="form-check-input item-checkbox">
                                                <input type="hidden" class="goodsId" value="${item.goods.id}">
                                            </td>
                                            <td>
                                                <img class="product-img" 
                                                     src="images/${item.goods.imgUrl}" 
                                                     alt="${item.goods.keywords}">
                                            </td>
                                            <td>
                                                <div class="product-name" title="${item.goods.keywords}">
                                                    ${item.goods.keywords}
                                                </div>
                                                <small class="text-muted">
                                                    <i class="fas fa-tag me-1"></i>颜色:红色, 规格:束
                                                </small>
                                            </td>
                                            <td>
                                                <span class="price">¥${item.goods.out_price}</span>
                                            </td>
                                            <td>
                                                <div class="quantity-control">
                                                    <button class="quantity-btn reduce-btn" data-id="${item.goods.id}">-</button>
                                                    <input type="text" class="quantity-input" value="${item.num}" readonly>
                                                    <button class="quantity-btn plus-btn" data-id="${item.goods.id}">+</button>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="price subtotal">¥${item.goods.out_price * item.num}</span>
                                            </td>
                                            <td>
                                                <button class="delete-btn" data-id="${item.goods.id}">
                                                    <i class="fas fa-trash-alt me-1"></i>删除
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                    
                    <!-- 底部操作栏 -->
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <a href="index" class="continue-shopping">
                                <i class="fas fa-arrow-left me-2"></i>继续购物
                            </a>
                        </div>
                        <div>
                            <button class="btn btn-outline-danger" id="clearSelected">
                                <i class="fas fa-trash me-2"></i>删除选中
                            </button>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-4">
                    <!-- 购物车汇总 -->
                    <div class="cart-summary">
                        <h5 class="mb-3"><i class="fas fa-calculator me-2"></i>订单汇总</h5>
                        
                        <div class="summary-row">
                            <span>商品件数：</span>
                            <span id="totalItems">0 件</span>
                        </div>
                        
                        <div class="summary-row">
                            <span>商品总价：</span>
                            <span id="totalPrice">¥0.00</span>
                        </div>
                        
                        <div class="summary-row">
                            <span>运费：</span>
                            <span class="text-success">免费</span>
                        </div>
                        
                        <div class="summary-row">
                            <span>应付总额：</span>
                            <span id="finalTotal">¥0.00</span>
                        </div>
                        
                        <button class="checkout-btn" id="checkoutBtn" disabled>
                            <i class="fas fa-credit-card me-2"></i>去结算
                        </button>
                        
                        <div class="text-center mt-3">
                            <small class="text-muted">
                                <i class="fas fa-shield-alt me-1"></i>
                                支持7天无理由退货
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="js/jquery-1.10.2.js"></script>
<script src="js/bootstrap.min.js"></script>
<script>
    $(document).ready(function() {
        // 全选功能
        $('#checkAll').on('change', function() {
            $('.item-checkbox').prop('checked', $(this).prop('checked'));
            updateSummary();
        });
        
        // 单项选择
        $('.item-checkbox').on('change', function() {
            updateSummary();
            updateCheckAllStatus();
        });
        
        // 更新全选状态
        function updateCheckAllStatus() {
            const totalItems = $('.item-checkbox').length;
            const checkedItems = $('.item-checkbox:checked').length;
            $('#checkAll').prop('checked', totalItems === checkedItems && totalItems > 0);
        }
        
        // 数量增减
        $('.reduce-btn').on('click', function() {
            const $row = $(this).closest('tr');
            const $input = $row.find('.quantity-input');
            let quantity = parseInt($input.val());
            
            if (quantity > 1) {
                quantity--;
                $input.val(quantity);
                updateRowSubtotal($row);
                updateSummary();
            }
        });
        
        $('.plus-btn').on('click', function() {
            const $row = $(this).closest('tr');
            const $input = $row.find('.quantity-input');
            let quantity = parseInt($input.val());
            
            quantity++;
            $input.val(quantity);
            updateRowSubtotal($row);
            updateSummary();
        });
        
        // 更新行小计
        function updateRowSubtotal($row) {
            const price = parseFloat($row.find('.price').first().text().replace('¥', ''));
            const quantity = parseInt($row.find('.quantity-input').val());
            const subtotal = price * quantity;
            $row.find('.subtotal').text('¥' + subtotal.toFixed(2));
        }
        
        // 删除商品
        $('.delete-btn').on('click', function() {
            if (confirm('确定要删除这个商品吗？')) {
                $(this).closest('tr').fadeOut(300, function() {
                    $(this).remove();
                    updateSummary();
                    updateCheckAllStatus();
                });
            }
        });
        
        // 删除选中商品
        $('#clearSelected').on('click', function() {
            const selectedItems = $('.item-checkbox:checked').length;
            if (selectedItems === 0) {
                alert('请先选择要删除的商品');
                return;
            }
            
            if (confirm(`确定要删除选中的 ${selectedItems} 个商品吗？`)) {
                $('.item-checkbox:checked').closest('tr').fadeOut(300, function() {
                    $(this).remove();
                    updateSummary();
                    updateCheckAllStatus();
                });
            }
        });
        
        // 更新订单汇总
        function updateSummary() {
            let totalItems = 0;
            let totalPrice = 0;
            
            $('.item-checkbox:checked').each(function() {
                const $row = $(this).closest('tr');
                const quantity = parseInt($row.find('.quantity-input').val());
                const subtotal = parseFloat($row.find('.subtotal').text().replace('¥', ''));
                
                totalItems += quantity;
                totalPrice += subtotal;
            });
            
            $('#totalItems').text(totalItems + ' 件');
            $('#totalPrice').text('¥' + totalPrice.toFixed(2));
            $('#finalTotal').text('¥' + totalPrice.toFixed(2));
            
            // 更新结算按钮状态
            $('#checkoutBtn').prop('disabled', totalItems === 0);
        }
        
        // 去结算
        $('#checkoutBtn').on('click', function() {
            const selectedItems = $('.item-checkbox:checked').length;
            if (selectedItems === 0) {
                alert('请选择要结算的商品');
                return;
            }
            
            // 这里可以跳转到结算页面
            window.location.href = 'checkout.jsp';
        });
        
        // 初始化
        updateSummary();
        updateCheckAllStatus();
        
        // 商品名称悬停显示完整内容
        $('.product-name').on('mouseenter', function() {
            const fullText = $(this).attr('title');
            if ($(this).text() !== fullText) {
                $(this).attr('data-original', $(this).text());
                $(this).text(fullText);
            }
        }).on('mouseleave', function() {
            const originalText = $(this).attr('data-original');
            if (originalText) {
                $(this).text(originalText);
            }
        });
    });
</script>
</body>
</html>