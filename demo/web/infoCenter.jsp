<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.css">
    <style>
        .profile-card {
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }
        .profile-header {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            border-top-left-radius: 10px;
            border-top-right-radius: 10px;
        }
        .avatar-upload {
            position: relative;
            cursor: pointer;
        }
        .avatar-upload input {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            cursor: pointer;
        }
        .function-card {
            transition: all 0.3s ease;
        }
        .function-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }
        .nav-pills .nav-link.active {
            background-color: #ff4d4f;
        }
        .form-file-label {
            cursor: pointer;
        }
        .gender-icon {
            font-size: 1.2em;
            vertical-align: middle;
            display: inline-block;
        }
        .gender-male {
            color: #007bff;
        }
        .gender-female {
            color: #dc3545;
        }
        .profile-username {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            margin-bottom: 0.5rem;
        }
        .profile-username h4 {
            margin: 0;
            display: inline-block;
        }
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand fs-4 fw-bold text-white" href="#">小夏商店</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <c:choose>
                        <c:when test="${empty sessionScope.customer}">
                            <li class="nav-item">
                                <a class="nav-link text-white" href="login">登录</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="register">注册</a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="#">欢迎您：${sessionScope.customer.username}</a>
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
                                    <c:when test="${sessionScope.cart==null}">0</c:when>
                                    <c:otherwise>${sessionScope.cart.size()}</c:otherwise>
                                </c:choose>
                            </span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white active" href="infoCenter">个人中心</a>
                    </li>
                    <!-- 添加搜索框 -->
                    <form class="d-flex me-auto" action="index" method="get">
                        <input type="text" name="keywords" class="form-control me-2" placeholder="搜索商品..." value="${param.keywords}">
                        <button class="btn btn-danger" type="submit">搜索</button>
                    </form>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 个人中心内容区域 -->
    <div class="container mt-5 mb-5">
        <div class="row">
            <!-- 左侧个人信息卡片 -->
            <div class="col-lg-3 col-md-4 mb-4">
                <div class="profile-card">
                    <div class="profile-header p-4 text-white">
                        <h3 class="mb-0">个人资料</h3>
                    </div>
                    <div class="p-4 text-center">
                        <!-- 头像区域 -->
                        <div class="avatar-upload mb-4">
                            <div class="text-danger mb-2" id="upload-status">
                                <%= request.getAttribute("uploadMessage") != null ? request.getAttribute("uploadMessage") : "" %>
                            </div>
                            <form id="avatar-form" action="upload" method="post" enctype="multipart/form-data">
                                <img id="profile-avatar" 
                                     src="${pageContext.request.contextPath}/upload/${sessionScope.customer.imgUrl}"
                                     style="cursor: pointer; width: 120px; height: 120px;"
                                     onclick="document.getElementById('avatar-input').click()">
                                <input type="file" id="avatar-input" name="cusImg" accept="image/*" style="display: none;" 
                                       onchange="document.getElementById('avatar-form').submit()">
                            </form>
                        </div>
                        <div class="profile-username">
                            <h4>${sessionScope.customer.username}</h4>
                            <span class="gender-icon ${sessionScope.customer.gender == '男' ? 'gender-male' : 'gender-female'}">
                                ${sessionScope.customer.gender == '男' ? '♂' : '♀'}
                            </span>
                        </div>
                        <p class="text-muted mb-3">普通会员</p>
                        <a href="editProfile.jsp" class="btn btn-sm btn-danger">编辑资料</a>
                    </div>
                </div>
            </div>

            <!-- 右侧功能区域 -->
            <div class="col-lg-9 col-md-8">
                <!-- 个人中心导航 -->
                <div class="mb-4">
                    <ul class="nav nav-pills justify-content-center">
                        <li class="nav-item">
                            <a class="nav-link active" href="#order" data-bs-toggle="tab">我的订单</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#address" data-bs-toggle="tab">收货地址</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#coupon" data-bs-toggle="tab">我的优惠券</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#favorites" data-bs-toggle="tab">收藏夹</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#security" data-bs-toggle="tab">账户安全</a>
                        </li>
                    </ul>
                </div>

                <!-- 选项卡内容区域 -->
                <div class="tab-content">
                    <!-- 我的订单 -->
                    <div id="order" class="tab-pane fade show active">
                        <div class="row g-4">
                            <div class="col-md-12">
                                <div class="card profile-card">
                                    <div class="card-header d-flex justify-content-between align-items-center">
                                        <h5 class="mb-0">我的订单</h5>
                                        <a href="orderList" class="text-danger">查看全部订单</a>
                                    </div>
                                    <div class="card-body">
                                        <div class="row">
                                            <a href="orderList?status=unpaid" class="col-md-3 text-center function-card p-3 bg-light rounded-3 text-decoration-none">
                                                <div class="p-3">
                                                    <i class="bi bi-wallet2 fs-1 text-danger mb-2"></i>
                                                    <p class="mb-0">待付款</p>
                                                    <p class="text-danger fw-bold">2</p>
                                                </div>
                                            </a>
                                            <a href="orderList?status=paid" class="col-md-3 text-center function-card p-3 bg-light rounded-3 text-decoration-none">
                                                <div class="p-3">
                                                    <i class="bi bi-box-seam fs-1 text-danger mb-2"></i>
                                                    <p class="mb-0">待发货</p>
                                                    <p class="text-danger fw-bold">1</p>
                                                </div>
                                            </a>
                                            <a href="orderList?status=shipped" class="col-md-3 text-center function-card p-3 bg-light rounded-3 text-decoration-none">
                                                <div class="p-3">
                                                    <i class="bi bi-truck fs-1 text-danger mb-2"></i>
                                                    <p class="mb-0">待收货</p>
                                                    <p class="text-danger fw-bold">3</p>
                                                </div>
                                            </a>
                                            <a href="orderList?status=completed" class="col-md-3 text-center function-card p-3 bg-light rounded-3 text-decoration-none">
                                                <div class="p-3">
                                                    <i class="bi bi-check-circle fs-1 text-danger mb-2"></i>
                                                    <p class="mb-0">已完成</p>
                                                    <p class="text-danger fw-bold">15</p>
                                                </div>
                                            </a>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- 收货地址 -->
                    <div id="address" class="tab-pane fade">
                        <div class="row g-4">
                            <div class="col-md-12">
                                <div class="card profile-card">
                                    <div class="card-header d-flex justify-content-between align-items-center">
                                        <h5 class="mb-0">收货地址</h5>
                                        <a href="${pageContext.request.contextPath}/address/list" class="text-danger">管理全部地址</a>
                                    </div>
                                    <div class="card-body">
                                        <c:choose>
                                            <c:when test="${empty addressList}">
                                                <div class="alert alert-info" role="alert">
                                                    您还没有设置收货地址，请点击"添加新地址"按钮添加收货地址。
                                                </div>
                                                <div class="text-center mt-3">
                                                    <a href="${pageContext.request.contextPath}/address/add" class="btn btn-danger">
                                                        <i class="bi bi-plus-circle me-2"></i>添加新地址
                                                    </a>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="row">
                                                    <c:forEach items="${addressList}" var="address" begin="0" end="1">
                                                        <div class="col-md-6 mb-3">
                                                            <div class="card">
                                                                <div class="card-body">
                                                                    <h6 class="card-subtitle mb-2 text-muted">
                                                                        ${address.isDefault == '1' ? '默认地址' : '收货地址'}
                                                                    </h6>
                                                                    <p class="card-text">${address.detail}</p>
                                                                    <p class="card-text">
                                                                        <small class="text-muted">收货人: ${sessionScope.customer.username}</small><br>
                                                                        <small class="text-muted">联系电话: ${sessionScope.customer.tel}</small>
                                                                    </p>
                                                                    <a href="${pageContext.request.contextPath}/address/edit?id=${address.id}" class="btn btn-sm btn-outline-danger">编辑</a>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </c:forEach>
                                                </div>
                                                
                                                <div class="text-center mt-3">
                                                    <a href="${pageContext.request.contextPath}/address/list" class="btn btn-outline-danger">
                                                        查看全部地址
                                                    </a>
                                                    <a href="${pageContext.request.contextPath}/address/add" class="btn btn-danger ms-2">
                                                        <i class="bi bi-plus-circle me-2"></i>添加新地址
                                                    </a>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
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
        // 头像上传功能
        document.getElementById('avatar-upload').addEventListener('change', function(e) {
            if (e.target.files && e.target.files[0]) {
                const formData = new FormData(document.getElementById('avatar-form'));
                
                fetch('/upload', {
                    method: 'POST',
                    body: formData
                })
                .then(response => response.json())
                .then(data => {
                    if(data.success) {
                        // 更新头像显示
                        document.getElementById('profile-avatar').src = data.fileUrl + '?t=' + new Date().getTime();
                        // 可选：显示成功提示
                        alert('头像更新成功');
                    } else {
                        alert('上传失败：' + data.message);
                    }
                })
                .catch(error => console.error('Error:', error));
            }
        });

        var originalEmail = '${sessionScope.customer.email}';
        var emailValid = true;

        $("#email").blur(function() {
            var email = $(this).val().trim();
            var $validationMsg = $("#email-validation");

            if (email === originalEmail) {
                $validationMsg.removeClass("show text-danger text-success").text("");
                emailValid = true;
                return;
            }

            if (email === "") {
                $validationMsg.removeClass("text-success").addClass("show text-danger").text("邮箱不能为空");
                emailValid = false;
                return;
            }

            // 简单邮箱格式校验
            if (!/^[\\w.-]+@[\\w.-]+\\.[a-zA-Z]{2,}$/.test(email)) {
                $validationMsg.removeClass("text-success").addClass("show text-danger").text("邮箱格式不正确");
                emailValid = false;
                return;
            }

            $validationMsg.removeClass("text-danger text-success").addClass("show").text("正在验证...");

            $.ajax({
                type: "POST",
                url: "isExistEmail",
                data: { email: email },
                dataType: "json",
                success: function(exist) {
                    if (exist) {
                        $validationMsg.removeClass("text-success").addClass("text-danger").text("该邮箱已被注册");
                        emailValid = false;
                    } else {
                        $validationMsg.removeClass("text-danger").addClass("text-success").text("该邮箱可用");
                        emailValid = true;
                    }
                },
                error: function() {
                    $validationMsg.removeClass("text-success").addClass("text-danger").text("验证失败，请重试");
                    emailValid = false;
                }
            });
        });

        // 表单提交时校验
        $("#editProfileForm").submit(function(e) {
            // ...已有校验...
            if (!emailValid) {
                e.preventDefault();
                alert("请修正邮箱错误！");
                return false;
            }
        });
    </script>
</body>
</html>