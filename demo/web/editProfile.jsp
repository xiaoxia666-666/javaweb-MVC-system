<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>编辑个人资料 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script src="js/jquery-1.10.2.js"></script>
    <style>
        .profile-edit-card {
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-top: 2rem;
        }
        .form-label {
            font-weight: 500;
        }
        .required-field::after {
            content: "*";
            color: red;
            margin-left: 4px;
        }
        .btn-save {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            border: none;
            color: white;
            padding: 10px 30px;
            border-radius: 25px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-save:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 78, 80, 0.3);
            color: white;
        }
        .form-control:focus {
            border-color: #ff4e50;
            box-shadow: 0 0 0 0.2rem rgba(255, 78, 80, 0.25);
        }
        .validation-message {
            font-size: 0.875rem;
            margin-top: 0.25rem;
            display: none;
        }
        .validation-message.show {
            display: block;
        }
        .validation-message.text-danger {
            color: #dc3545;
        }
        .validation-message.text-success {
            color: #198754;
        }
    </style>
    <script>
        $(function() {
            var originalUsername = '${sessionScope.customer.username}';
            var originalTel = '${sessionScope.customer.tel}';
            var originalEmail = '${sessionScope.customer.email}';
            var usernameValid = true;
            var telValid = true;
            var emailValid = true;

            // 用户名异步校验
            $("#username").blur(function() {
                var username = $(this).val().trim();
                var $validationMsg = $("#username-validation");

                if (username === originalUsername) {
                    $validationMsg.removeClass("show text-danger text-success").text("");
                    usernameValid = true;
                    return;
                }

                if (username === "") {
                    $validationMsg.removeClass("text-success").addClass("show text-danger").text("用户名不能为空");
                    usernameValid = false;
                    return;
                }

                if (username.length < 3) {
                    $validationMsg.removeClass("text-success").addClass("show text-danger").text("用户名长度不能小于3个字符");
                    usernameValid = false;
                    return;
                }

                $validationMsg.removeClass("text-danger text-success").addClass("show").text("正在验证...");

                $.ajax({
                    type: "POST",
                    url: "isExistUsername",
                    data: { username: username },
                    dataType: "json",
                    success: function(exist) {
                        if (exist) {
                            $validationMsg.removeClass("text-success").addClass("text-danger").text("该用户名已被使用");
                            usernameValid = false;
                        } else {
                            $validationMsg.removeClass("text-danger").addClass("text-success").text("该用户名可用");
                            usernameValid = true;
                        }
                    },
                    error: function() {
                        $validationMsg.removeClass("text-success").addClass("text-danger").text("验证失败，请重试");
                        usernameValid = false;
                    }
                });
            });

            // 手机号异步校验
            $("#tel").blur(function() {
                var tel = $(this).val().trim();
                var $validationMsg = $("#tel-validation");

                if (tel === originalTel) {
                    $validationMsg.removeClass("show text-danger text-success").text("");
                    telValid = true;
                    return;
                }

                if (tel === "") {
                    $validationMsg.removeClass("text-success").addClass("show text-danger").text("手机号不能为空");
                    telValid = false;
                    return;
                }

                if (!/^1[3-9]\d{9}$/.test(tel)) {
                    $validationMsg.removeClass("text-success").addClass("show text-danger").text("请输入正确的手机号码格式");
                    telValid = false;
                    return;
                }

                $validationMsg.removeClass("text-danger text-success").addClass("show").text("正在验证...");

                $.ajax({
                    type: "POST",
                    url: "isExistTel",
                    data: { tel: tel },
                    dataType: "json",
                    success: function(exist) {
                        if (exist) {
                            $validationMsg.removeClass("text-success").addClass("text-danger").text("该手机号已被注册");
                            telValid = false;
                        } else {
                            $validationMsg.removeClass("text-danger").addClass("text-success").text("该手机号可用");
                            telValid = true;
                        }
                    },
                    error: function() {
                        $validationMsg.removeClass("text-success").addClass("text-danger").text("验证失败，请重试");
                        telValid = false;
                    }
                });
            });

            // 密码确认验证
            $("#confirmPass").blur(function() {
                var pass = $("#pass").val();
                var confirmPass = $(this).val();
                var $validationMsg = $("#confirmPass-validation");

                if (pass === "" && confirmPass === "") {
                    $validationMsg.removeClass("show text-danger text-success").text("");
                    return;
                }

                if (pass !== confirmPass) {
                    $validationMsg.removeClass("text-success").addClass("show text-danger").text("两次输入的密码不一致");
                } else {
                    $validationMsg.removeClass("text-danger").addClass("show text-success").text("密码一致");
                }
            });

            // 邮箱异步校验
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

                // 邮箱格式验证
                var emailRegex = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
                if (!emailRegex.test(email)) {
                    $validationMsg.removeClass("text-success").addClass("show text-danger").text("请输入正确的邮箱格式");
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

            // 输入时清除验证消息
            $("#username, #tel, #email, #pass, #confirmPass").on("input", function() {
                $(this).next(".validation-message").removeClass("show text-danger text-success").text("");
            });

            // 表单提交验证
            $("#editProfileForm").submit(function(e) {
                var pass = $("#pass").val();
                var confirmPass = $("#confirmPass").val();
                
                // 如果密码字段有值，则验证一致性
                if (pass !== "" || confirmPass !== "") {
                    if (pass !== confirmPass) {
                        e.preventDefault();
                        alert("两次输入的密码不一致！");
                        return false;
                    }
                }

                if (!usernameValid) {
                    e.preventDefault();
                    alert("请修正用户名错误！");
                    return false;
                }

                if (!telValid) {
                    e.preventDefault();
                    alert("请修正手机号错误！");
                    return false;
                }
                
                if (!emailValid) {
                    e.preventDefault();
                    alert("请修正邮箱错误！");
                    return false;
                }
            });
        });
    </script>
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
                    <li class="nav-item">
                        <a class="nav-link text-white" href="#">欢迎您：${sessionScope.customer.username}</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="logout">退出</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="infoCenter">返回个人中心</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 编辑个人资料内容 -->
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card profile-card">
                    <div class="card-header bg-white py-3">
                        <h4 class="mb-0">编辑个人资料</h4>
                    </div>
                    <div class="card-body">
                        <!-- 显示错误消息 -->
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                ${error}
                            </div>
                        </c:if>
                        
                        <!-- 显示成功消息 -->
                        <c:if test="${not empty sessionScope.success}">
                            <div class="alert alert-success" role="alert">
                                ${sessionScope.success}
                            </div>
                            <c:remove var="success" scope="session" />
                        </c:if>

                        <form action="${pageContext.request.contextPath}/updateProfile" method="post" onsubmit="return validateForm()">
                            <div class="mb-3">
                                <label class="form-label required-field">用户名</label>
                                <input type="text" class="form-control" name="username" id="username" 
                                       value="${sessionScope.customer.username}" required>
                                <div class="validation-message" id="username-validation"></div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">密码</label>
                                <input type="password" class="form-control" name="pass" id="pass">
                                <div class="form-text">不修改请留空</div>
                                <div class="validation-message" id="pass-validation"></div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">确认密码</label>
                                <input type="password" class="form-control" name="confirmPass" id="confirmPass">
                                <div class="validation-message" id="confirmPass-validation"></div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label required-field">手机号码</label>
                                <input type="tel" class="form-control" name="tel" id="tel" 
                                       value="${sessionScope.customer.tel}" required>
                                <div class="validation-message" id="tel-validation"></div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label required-field">邮箱</label>
                                <input type="email" class="form-control" name="email" id="email" 
                                       value="${sessionScope.customer.email}" required>
                                <div class="validation-message" id="email-validation"></div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">收货地址管理</label>
                                <div class="card p-3">
                                    <p>您可以在个人中心的地址管理页面添加和管理多个收货地址。</p>
                                    <div class="d-flex gap-2">
                                        <a href="${pageContext.request.contextPath}/address/list" class="btn btn-outline-danger">管理已有地址</a>
                                        <a href="${pageContext.request.contextPath}/address/add" class="btn btn-danger">添加新地址</a>
                                    </div>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label required-field">性别</label>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="gender" id="genderMale" 
                                           value="男" ${sessionScope.customer.gender == '男' ? 'checked' : ''}>
                                    <label class="form-check-label" for="genderMale">
                                        男
                                    </label>
                                </div>
                                <div class="form-check">
                                    <input class="form-check-input" type="radio" name="gender" id="genderFemale" 
                                           value="女" ${sessionScope.customer.gender == '女' ? 'checked' : ''}>
                                    <label class="form-check-label" for="genderFemale">
                                        女
                                    </label>
                                </div>
                            </div>

                            <div class="text-center mt-4">
                                <button type="submit" class="btn btn-save" id="submitBtn">保存修改</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html> 