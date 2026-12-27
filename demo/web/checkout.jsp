<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单结算 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script src="js/jquery-1.10.2.js"></script>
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
                <li class="breadcrumb-item active" aria-current="page">订单结算</li>
            </ol>
        </nav>
    </div>

    <!-- 结算页内容 -->
    <div class="container my-5">
        <div class="row">
            <!-- 左侧商品信息 -->
            <div class="col-md-8">
                <div class="card mb-4">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">商品清单</h5>
                    </div>
                    <div class="card-body">
                        <!-- 商品列表 -->
                        <c:choose>
                            <c:when test="${sessionScope.checkoutItems != null && sessionScope.checkoutItems.size() > 0}">
                                <c:forEach items="${sessionScope.checkoutItems}" var="item">
                                    <div class="row mb-4 d-flex align-items-center">
                                        <div class="col-md-2">
                                            <img src="images/${item.goods.imgUrl}" class="img-fluid rounded" alt="${item.goods.keywords}">
                                        </div>
                                        <div class="col-md-4">
                                            <h6 class="text-muted">${item.goods.keywords}</h6>
                                            <p class="small text-muted mb-0">商品编号: ${item.goods.code}</p>
                                            <p class="small text-muted mb-0">规格: ${item.goods.spec}</p>
                                        </div>
                                        <div class="col-md-2 text-center">
                                            <p class="text-danger mb-0">¥${item.goods.out_price}</p>
                                        </div>
                                        <div class="col-md-2 text-center">
                                            <p class="mb-0">x ${item.num}</p>
                                        </div>
                                        <div class="col-md-2 text-end">
                                            <p class="text-danger fw-bold mb-0">¥${item.goods.out_price * item.num}</p>
                                        </div>
                                    </div>
                                    <hr class="my-4">
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center py-5">
                                    <h5 class="text-muted">暂无结算商品</h5>
                                    <a href="index" class="btn btn-primary mt-3">返回购物</a>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- 收货地址 -->
                <div class="card mb-4">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">收货地址</h5>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${empty sessionScope.addressList}">
                                <!-- 没有保存的地址，显示地址表单 -->
                                <div class="alert alert-info" role="alert">
                                    您还没有保存的收货地址，请填写以下信息。或者 <a href="${pageContext.request.contextPath}/address/add" class="alert-link">添加并管理您的地址</a>。
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label for="firstName" class="form-label">收货人姓名</label>
                                        <input type="text" class="form-control" id="firstName" value="${sessionScope.customer != null ? sessionScope.customer.realname : ''}" required>
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label for="phoneNumber" class="form-label">手机号码</label>
                                        <input type="tel" class="form-control" id="phoneNumber" value="${sessionScope.customer != null ? sessionScope.customer.tel : ''}" required>
                                    </div>
                                    <div class="col-md-12 mb-3">
                                        <label for="address" class="form-label">详细地址</label>
                                        <textarea class="form-control" id="address" rows="3" required>${sessionScope.customer != null ? sessionScope.customer.address : ''}</textarea>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <!-- 有保存的地址，显示地址选择 -->
                                <div class="mb-3">
                                    <p class="mb-2">请选择收货地址：</p>
                                    <div class="row">
                                        <c:forEach items="${sessionScope.addressList}" var="address" varStatus="status">
                                            <div class="col-md-6 mb-3">
                                                <div class="card address-select-card ${address.isDefault == '1' ? 'border-danger' : ''}">
                                                    <div class="card-body">
                                                        <div class="form-check">
                                                            <input class="form-check-input" type="radio" name="selectedAddress" 
                                                                   id="address${status.index}" value="${address.id}" 
                                                                   ${address.isDefault == '1' || status.index == 0 ? 'checked' : ''}>
                                                            <label class="form-check-label" for="address${status.index}">
                                                                <div>
                                                                    <strong>${sessionScope.customer.realname}</strong>
                                                                    <c:if test="${address.isDefault == '1'}">
                                                                        <span class="badge bg-danger ms-2">默认</span>
                                                                    </c:if>
                                                                </div>
                                                                <div class="text-muted">${sessionScope.customer.tel}</div>
                                                                <div>${address.detail}</div>
                                                            </label>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                    <div class="mt-2">
                                        <a href="${pageContext.request.contextPath}/address/list" class="text-decoration-none">
                                            <i class="bi bi-plus-circle"></i> 管理我的收货地址
                                        </a>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- 支付方式 -->
                <div class="card mb-4">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">支付方式</h5>
                    </div>
                    <div class="card-body">
                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="alipay" value="alipay" checked>
                            <label class="form-check-label" for="alipay">
                                支付宝
                            </label>
                        </div>
                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="wechat" value="wechat">
                            <label class="form-check-label" for="wechat">
                                微信支付
                            </label>
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="card" value="card">
                            <label class="form-check-label" for="card">
                                银行卡
                            </label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- 右侧订单摘要 -->
            <div class="col-md-4">
                <div class="card mb-4 sticky-top" style="top: 20px;">
                    <div class="card-header bg-white py-3">
                        <h5 class="mb-0">订单摘要</h5>
                    </div>
                    <div class="card-body">
                        <ul class="list-group list-group-flush">
                            <!-- 使用总金额 -->
                            <c:choose>
                                <c:when test="${sessionScope.orderSource == 'cart' && sessionScope.cartTotalPrice != null}">
                                    <!-- 从购物车来的订单使用cartTotalPrice -->
                                    <c:set var="totalPrice" value="${sessionScope.cartTotalPrice}" />
                                </c:when>
                                <c:otherwise>
                                    <!-- 其他来源使用原有计算方法 -->
                                    <c:set var="totalPrice" value="0" />
                                    <c:if test="${sessionScope.checkoutItems != null}">
                                        <c:forEach items="${sessionScope.checkoutItems}" var="item">
                                            <c:set var="totalPrice" value="${totalPrice + (item.goods.out_price * item.num)}" />
                                        </c:forEach>
                                    </c:if>
                                </c:otherwise>
                            </c:choose>

                            <li class="list-group-item d-flex justify-content-between align-items-center border-0 px-0 pb-0">
                                商品总额
                                <span>¥${totalPrice}</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center px-0">
                                运费
                                <span>免运费</span>
                            </li>
                            <li class="list-group-item d-flex justify-content-between align-items-center border-0 px-0 mb-3">
                                <div>
                                    <strong>应付总额</strong>
                                </div>
                                <span><strong>¥${totalPrice}</strong></span>
                            </li>
                        </ul>

                        <button type="button" class="btn btn-danger btn-lg w-100" onclick="submitOrder()">
                            提交订单
                        </button>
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
        
        function submitOrder() {
            // 获取表单数据
            let name, phone, address, addressId;
            
            // 检查是否有选中的地址
            const selectedAddressRadio = document.querySelector('input[name="selectedAddress"]:checked');
            
            if (selectedAddressRadio) {
                // 使用选中的已保存地址
                addressId = selectedAddressRadio.value;
                const addressLabel = selectedAddressRadio.nextElementSibling;
                name = addressLabel.querySelector('strong').textContent;
                phone = addressLabel.querySelector('.text-muted').textContent;
                address = addressLabel.querySelector('div:last-child').textContent;
            } else {
                // 使用手动输入的地址
                name = document.getElementById('firstName').value;
                phone = document.getElementById('phoneNumber').value;
                address = document.getElementById('address').value;
                addressId = '';
                
                // 表单验证
                if (!name || !phone || !address) {
                    alert('请填写完整的收货信息');
                    return;
                }
            }
            
            // 获取选中的支付方式
            let paymentMethod = '';
            document.querySelectorAll('input[name="paymentMethod"]').forEach(radio => {
                if (radio.checked) {
                    paymentMethod = radio.value;
                }
            });
            
            if (!paymentMethod) {
                alert('请选择支付方式');
                return;
            }
            
            // 创建表单提交
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'placeOrder';
            
            // 添加表单字段
            const addField = (name, value) => {
                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = name;
                input.value = value;
                form.appendChild(input);
            };
            
            addField('shippingName', name);
            addField('shippingPhone', phone);
            addField('shippingAddress', address);
            addField('paymentMethod', paymentMethod);
            
            if (addressId) {
                addField('addressId', addressId);
            }
            
            // 添加表单到页面并提交
            document.body.appendChild(form);
            form.submit();
        }
        
        // 为地址卡片添加点击事件，点击卡片时选中对应的单选按钮
        document.querySelectorAll('.address-select-card').forEach(card => {
            card.addEventListener('click', function() {
                const radio = this.querySelector('input[type="radio"]');
                radio.checked = true;
            });
        });
    </script>

    <style>
        /* ... existing styles ... */
        .address-select-card {
            transition: all 0.2s ease-in-out;
            cursor: pointer;
        }
        .address-select-card:hover {
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .address-select-card .form-check {
            padding-left: 0;
        }
        .address-select-card .form-check-input {
            float: left;
            margin-right: 10px;
            margin-top: 8px;
        }
        .address-select-card .form-check-label {
            display: block;
            width: 100%;
            cursor: pointer;
        }
    </style>
</body>
</html> 