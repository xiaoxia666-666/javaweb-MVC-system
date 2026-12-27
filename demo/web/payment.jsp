<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单支付 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script src="js/jquery-1.10.2.js"></script>
    <style>
        .payment-logo {
            width: 120px;
            height: auto;
            margin-bottom: 10px;
        }
        
        .payment-option {
            border: 2px solid #dee2e6;
            border-radius: 10px;
            padding: 20px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .payment-option.active {
            border-color: #dc3545;
        }
        
        .payment-qrcode {
            max-width: 200px;
            margin: 0 auto;
        }
        
        .countdown {
            font-size: 1.2rem;
            font-weight: bold;
            color: #dc3545;
        }
        
        .payment-success-icon {
            font-size: 4rem;
            color: #28a745;
            margin-bottom: 1rem;
        }
        
        /* 支付完成动画效果 */
        @keyframes checkmark {
            0% {
                transform: scale(0);
                opacity: 0;
            }
            50% {
                transform: scale(1.2);
            }
            100% {
                transform: scale(1);
                opacity: 1;
            }
        }
        
        .animate-checkmark {
            animation: checkmark 0.5s ease-in-out forwards;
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
                <li class="breadcrumb-item"><a href="checkout">订单结算</a></li>
                <li class="breadcrumb-item active" aria-current="page">订单支付</li>
            </ol>
        </nav>
    </div>

    <!-- 支付页内容 -->
    <div class="container my-5">
        <!-- 订单信息 -->
        <div class="row mb-4">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">订单信息</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-6">
                                <p class="mb-1"><strong>订单编号：</strong><c:out value="${sessionScope.orderId}" /></p>
                                <p class="mb-1"><strong>收货人：</strong><c:out value="${sessionScope.shippingName}" /></p>
                                <p class="mb-1"><strong>联系电话：</strong><c:out value="${sessionScope.shippingPhone}" /></p>
                                <p class="mb-1"><strong>收货地址：</strong><c:out value="${sessionScope.shippingAddress}" /></p>
                            </div>
                            <div class="col-md-6 text-md-end">
                                <p class="mb-1"><strong>下单时间：</strong><c:out value="${sessionScope.orderTime}" /></p>
                                <p class="mb-1"><strong>支付方式：</strong><c:out value="${sessionScope.paymentMethod}" /></p>
                                <p class="mb-1"><strong>应付金额：</strong><span class="text-danger fw-bold">¥<c:out value="${sessionScope.totalAmount}" /></span></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 支付选项 -->
        <div class="row mb-4" id="paymentOptions">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">请选择支付方式</h5>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <div class="payment-option <c:if test="${sessionScope.paymentMethod == '支付宝'}">active</c:if>" data-payment="alipay" onclick="selectPayment(this)">
                                    <div class="text-center">
                                        <img src="images/alipay.png" alt="支付宝" class="payment-logo">
                                        <h5>支付宝</h5>
                                        <p class="text-muted">使用支付宝扫码支付</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="payment-option <c:if test="${sessionScope.paymentMethod == '微信支付'}">active</c:if>" data-payment="wechat" onclick="selectPayment(this)">
                                    <div class="text-center">
                                        <img src="images/wechat.png" alt="微信支付" class="payment-logo">
                                        <h5>微信支付</h5>
                                        <p class="text-muted">使用微信扫码支付</p>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="payment-option <c:if test="${sessionScope.paymentMethod == '银行卡'}">active</c:if>" data-payment="card" onclick="selectPayment(this)">
                                    <div class="text-center">
                                        <img src="images/card.png" alt="银行卡" class="payment-logo">
                                        <h5>银行卡</h5>
                                        <p class="text-muted">使用银行卡在线支付</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 支付宝支付内容 -->
        <div class="row mb-4 d-none" id="alipayContent">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">支付宝扫码支付</h5>
                    </div>
                    <div class="card-body text-center">
                        <div class="row justify-content-center">
                            <div class="col-md-6">
                                <p>请使用支付宝扫描下方二维码完成支付</p>
                                <div class="payment-qrcode mb-3">
                                    <img src="images/alipay_qrcode.png" alt="支付宝二维码" class="img-fluid">
                                </div>
                                <p>付款金额: <span class="text-danger fw-bold">¥<c:out value="${sessionScope.totalAmount}" /></span></p>
                                <p>二维码有效期: <span class="countdown" id="countdown">05:00</span></p>
                                
                                <!-- 开发环境使用：模拟支付按钮 -->
                                <button class="btn btn-success mt-3" onclick="simulatePayment()">模拟支付完成</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 微信支付内容 -->
        <div class="row mb-4 d-none" id="wechatContent">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">微信扫码支付</h5>
                    </div>
                    <div class="card-body text-center">
                        <div class="row justify-content-center">
                            <div class="col-md-6">
                                <p>请使用微信扫描下方二维码完成支付</p>
                                <div class="payment-qrcode mb-3">
                                    <img src="images/wechat_qrcode.png" alt="微信二维码" class="img-fluid">
                                </div>
                                <p>付款金额: <span class="text-danger fw-bold">¥<c:out value="${sessionScope.totalAmount}" /></span></p>
                                <p>二维码有效期: <span class="countdown" id="countdown2">05:00</span></p>
                                
                                <!-- 开发环境使用：模拟支付按钮 -->
                                <button class="btn btn-success mt-3" onclick="simulatePayment()">模拟支付完成</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 银行卡支付内容 -->
        <div class="row mb-4 d-none" id="cardContent">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">银行卡支付</h5>
                    </div>
                    <div class="card-body">
                        <div class="row justify-content-center">
                            <div class="col-md-6">
                                <form id="cardPaymentForm">
                                    <div class="mb-3">
                                        <label for="cardNumber" class="form-label">卡号</label>
                                        <input type="text" class="form-control" id="cardNumber" placeholder="请输入16位银行卡号">
                                    </div>
                                    <div class="mb-3">
                                        <label for="cardHolder" class="form-label">持卡人姓名</label>
                                        <input type="text" class="form-control" id="cardHolder" placeholder="请输入持卡人姓名">
                                    </div>
                                    <div class="row mb-3">
                                        <div class="col-md-6">
                                            <label for="expiryDate" class="form-label">有效期</label>
                                            <input type="text" class="form-control" id="expiryDate" placeholder="MM/YY">
                                        </div>
                                        <div class="col-md-6">
                                            <label for="cvv" class="form-label">安全码</label>
                                            <input type="text" class="form-control" id="cvv" placeholder="CVV">
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <p>付款金额: <span class="text-danger fw-bold">¥<c:out value="${sessionScope.totalAmount}" /></span></p>
                                    </div>
                                    <div class="d-grid">
                                        <button type="button" class="btn btn-primary" onclick="processCardPayment()">确认支付</button>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 支付成功内容 -->
        <div class="row mb-4 d-none" id="paymentSuccess">
            <div class="col-md-12">
                <div class="card">
                    <div class="card-body text-center py-5">
                        <div class="payment-success-icon mb-4">
                            <i class="bi bi-check-circle-fill animate-checkmark"></i>
                        </div>
                        <h3 class="mb-3">支付成功</h3>
                        <p class="mb-4">您的订单已支付成功，我们将尽快为您发货</p>
                        <div class="row justify-content-center">
                            <div class="col-md-4">
                                <div class="d-grid gap-2">
                                    <a href="index" class="btn btn-outline-primary">继续购物</a>
                                    <a href="orderList?id=<c:out value="${sessionScope.orderId}" />&fromPayment=true" class="btn btn-primary">查看订单详情</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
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
        // 支付方式选择
        function selectPayment(element) {
            // 移除所有支付选项的活跃状态
            document.querySelectorAll('.payment-option').forEach(item => {
                item.classList.remove('active');
            });
            
            // 给当前选择的支付选项添加活跃状态
            element.classList.add('active');
            
            // 获取支付方式
            const paymentMethod = element.getAttribute('data-payment');
            
            // 隐藏所有支付内容
            document.getElementById('alipayContent').classList.add('d-none');
            document.getElementById('wechatContent').classList.add('d-none');
            document.getElementById('cardContent').classList.add('d-none');
            
            // 显示对应的支付内容
            document.getElementById(paymentMethod + 'Content').classList.remove('d-none');
            
            // 如果是支付宝或微信支付，启动倒计时
            if (paymentMethod === 'alipay' || paymentMethod === 'wechat') {
                startCountdown(paymentMethod === 'alipay' ? 'countdown' : 'countdown2');
            }
        }
        
        // 倒计时功能
        function startCountdown(elementId) {
            let minutes = 5;
            let seconds = 0;
            const countdownElement = document.getElementById(elementId);
            
            const timer = setInterval(() => {
                if (minutes === 0 && seconds === 0) {
                    clearInterval(timer);
                    countdownElement.textContent = "00:00";
                    alert("支付二维码已过期，请重新生成");
                    return;
                }
                
                if (seconds === 0) {
                    minutes--;
                    seconds = 59;
                } else {
                    seconds--;
                }
                
                countdownElement.textContent = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
            }, 1000);
            
            // 存储定时器ID，便于清除
            window.countdownTimer = timer;
        }
        
        // 模拟支付成功
        function simulatePayment() {
            // 隐藏支付选项和支付内容
            document.getElementById('paymentOptions').classList.add('d-none');
            document.getElementById('alipayContent').classList.add('d-none');
            document.getElementById('wechatContent').classList.add('d-none');
            document.getElementById('cardContent').classList.add('d-none');
            
            // 显示支付成功内容
            document.getElementById('paymentSuccess').classList.remove('d-none');
            
            // 清除倒计时
            if (window.countdownTimer) {
                clearInterval(window.countdownTimer);
            }
            
            // 提交支付成功信息到服务器
            submitPaymentResult();
        }
        
        // 处理银行卡支付
        function processCardPayment() {
            const cardNumber = document.getElementById('cardNumber').value;
            const cardHolder = document.getElementById('cardHolder').value;
            const expiryDate = document.getElementById('expiryDate').value;
            const cvv = document.getElementById('cvv').value;
            
            // 简单验证
            if (!cardNumber || !cardHolder || !expiryDate || !cvv) {
                alert("请填写完整的银行卡信息");
                return;
            }
            
            // 模拟银行卡支付处理
            setTimeout(() => {
                simulatePayment();
            }, 1500);
        }
        
        // 提交支付结果到服务器
        function submitPaymentResult() {
            // 获取当前选择的支付方式
            const activePaymentOption = document.querySelector('.payment-option.active');
            const paymentMethod = activePaymentOption ? activePaymentOption.getAttribute('data-payment') : '';
            
            // 使用AJAX提交支付结果
            $.ajax({
                url: 'completePayment',
                type: 'POST',
                data: {
                    orderId: '<c:out value="${sessionScope.orderId}" />',
                    paymentMethod: paymentMethod,
                    orderSource: '<c:out value="${sessionScope.orderSource}" default="" />'
                },
                success: function(response) {
                    console.log('支付结果已提交');
                },
                error: function(error) {
                    console.error('提交支付结果失败', error);
                }
            });
        }
        
        // 页面加载时，根据之前选择的支付方式自动选择
        window.onload = function() {
            // 获取支付方式
            const paymentMethod = '<c:out value="${sessionScope.paymentMethod}" />';
            
            // 默认选择支付宝，或根据之前选择的支付方式
            let targetPayment = 'alipay';
            
            if (paymentMethod === '微信支付') {
                targetPayment = 'wechat';
            } else if (paymentMethod === '银行卡') {
                targetPayment = 'card';
            }
            
            // 模拟点击对应的支付选项
            const paymentOption = document.querySelector(`.payment-option[data-payment="${targetPayment}"]`);
            if (paymentOption) {
                selectPayment(paymentOption);
            }
        };
    </script>
</body>
</html>
