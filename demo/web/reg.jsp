<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>用户注册 - 小夏商店</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Arial', sans-serif;
            padding: 2rem 0;
        }
        
        .register-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 0;
        }
        
        .register-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            max-width: 600px;
            width: 100%;
            backdrop-filter: blur(10px);
            transform: translateY(20px);
            opacity: 0;
            animation: slideUp 0.6s ease forwards;
        }
        
        @keyframes slideUp {
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }
        
        .register-header {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            color: white;
            text-align: center;
            padding: 2rem 1rem 1rem;
        }
        
        .register-header h2 {
            margin: 0;
            font-weight: 600;
            font-size: 1.8rem;
        }
        
        .register-header p {
            margin: 0.5rem 0 0 0;
            opacity: 0.9;
        }
        
        .register-body {
            padding: 2rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 0.5rem;
        }
        
        .form-control {
            border: 2px solid #e1e5e9;
            border-radius: 10px;
            padding: 12px 15px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: #ff4e50;
            box-shadow: 0 0 0 0.2rem rgba(255, 78, 80, 0.25);
            transform: translateY(-2px);
        }
        
        .btn-register {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            border: none;
            border-radius: 10px;
            padding: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            color: white;
            width: 100%;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }
        
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(255, 78, 80, 0.3);
            color: white;
        }
        
        .btn-verification {
            border-radius: 10px;
            padding: 8px 16px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .validation-message {
            font-size: 0.875rem;
            margin-top: 0.25rem;
            padding: 0.25rem 0;
            transition: all 0.3s ease;
        }
        
        .validation-success {
            color: #28a745;
        }
        
        .validation-error {
            color: #dc3545;
        }
        
        .login-link {
            text-align: center;
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px solid #e1e5e9;
        }
        
        .login-link a {
            color: #ff4e50;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        
        .login-link a:hover {
            color: #f9d423;
        }
        
        .brand-logo {
            position: absolute;
            top: 2rem;
            left: 2rem;
            color: white;
            font-size: 1.5rem;
            font-weight: bold;
            text-decoration: none;
            z-index: 10;
            transition: transform 0.3s ease;
        }
        
        .brand-logo:hover {
            transform: scale(1.05);
            color: white;
        }
        
        .input-group .form-control {
            border-top-right-radius: 0;
            border-bottom-right-radius: 0;
        }
        
        .input-group .btn {
            border-top-left-radius: 0;
            border-bottom-left-radius: 0;
            border-left: none;
        }
        
        .progress-container {
            margin-top: 1rem;
            margin-bottom: 1rem;
        }
        
        .password-strength {
            height: 5px;
            border-radius: 3px;
            transition: all 0.3s ease;
        }
        
        .strength-weak { background-color: #dc3545; }
        .strength-medium { background-color: #ffc107; }
        .strength-strong { background-color: #28a745; }
    </style>
</head>
<body>
    <a href="index" class="brand-logo">🏪 小夏商店</a>
    
    <div class="register-container">
        <div class="register-card">
            <div class="register-header">
                <h2>创建新账户</h2>
                <p>加入小夏商店，开启购物之旅</p>
            </div>
            
            <div class="register-body">
                <form action="/doReg" method="POST" id="registerForm">
                    <div class="row">
                        <!-- 姓名 -->
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="realname" class="form-label">姓名 *</label>
                                <input type="text" 
                                       class="form-control" 
                                       id="realname" 
                                       name="realname" 
                                       placeholder="请输入您的真实姓名"
                                       required>
                            </div>
                        </div>

                        <!-- 账号 -->
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="username" class="form-label">账号 *</label>
                                <input type="text" 
                                       class="form-control" 
                                       id="username" 
                                       name="username" 
                                       placeholder="请输入账号"
                                       required>
                                <div id="exist" class="validation-message"></div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <!-- 密码 -->
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="password" class="form-label">密码 *</label>
                                <input type="password" 
                                       class="form-control" 
                                       id="password" 
                                       name="pass" 
                                       placeholder="请输入密码"
                                       required>
                                <div class="progress-container">
                                    <div class="password-strength" id="passwordStrength"></div>
                                </div>
                            </div>
                        </div>

                        <!-- 确认密码 -->
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="confirmPassword" class="form-label">确认密码 *</label>
                                <input type="password" 
                                       class="form-control" 
                                       id="confirmPassword" 
                                       name="confirmPassword" 
                                       placeholder="请再次输入密码"
                                       required>
                                <div id="passwordMatch" class="validation-message"></div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <!-- 手机 -->
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="tel" class="form-label">手机号 *</label>
                                <div class="input-group">
                                    <input type="tel" 
                                           class="form-control" 
                                           id="tel" 
                                           name="tel" 
                                           placeholder="请输入手机号"
                                           maxlength="11"
                                           required>
                                    <button type="button" 
                                            class="btn btn-outline-danger btn-verification" 
                                            id="sendCodeBtn"
                                            onclick="sendVerificationCode()">
                                        获取验证码
                                    </button>
                                </div>
                                <div id="phoneValidation" class="validation-message"></div>
                            </div>
                        </div>

                        <!-- 验证码 -->
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="verificationCode" class="form-label">验证码 *</label>
                                <input type="text" 
                                       class="form-control" 
                                       id="verificationCode" 
                                       name="verificationCode" 
                                       placeholder="请输入验证码"
                                       required>
                            </div>
                        </div>
                    </div>

                    <!-- 邮箱 -->
                    <div class="form-group">
                        <label for="email" class="form-label">邮箱 (可选)</label>
                        <input type="email" 
                               class="form-control" 
                               id="email" 
                               name="email" 
                               placeholder="请输入邮箱地址">
                        <div id="emailValidation" class="validation-message"></div>
                    </div>

                    <button type="submit" class="btn btn-register">
                        注册账户
                    </button>
                </form>
                
                <div class="login-link">
                    <span>已有账户？</span>
                    <a href="login">立即登录</a>
                </div>
            </div>
        </div>
    </div>

    <script src="js/jquery-1.10.2.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script>
        $(function() {
            let countdownTimer;
            
            // 用户名验证
            $("#username").blur(function() {
                var username = $(this).val().trim();
                var $existMsg = $("#exist");
                
                if (username === "") {
                    $existMsg.text("账号不能为空").removeClass("validation-success").addClass("validation-error");
                    return;
                }
                
                if (username.length < 3) {
                    $existMsg.text("账号长度至少3个字符").removeClass("validation-success").addClass("validation-error");
                    return;
                }
                
                $.ajax({
                    type: "POST",
                    url: "/isExistUsername",
                    data: { username: username },
                    dataType: "json",
                    success: function(exist) {
                        $existMsg.text(exist ? "账号已被占用" : "账号可使用")
                            .removeClass(exist ? "validation-success" : "validation-error")
                            .addClass(exist ? "validation-error" : "validation-success");
                        if (exist) $("#username").focus();
                    },
                    error: function() {
                        $existMsg.text("验证失败，请重试").removeClass("validation-success").addClass("validation-error");
                    }
                });
            });

            $("#username").on("input", function() {
                $("#exist").text("");
            });
            
            // 密码强度检测
            $("#password").on("input", function() {
                const password = $(this).val();
                const strengthBar = $("#passwordStrength");
                let strength = 0;
                
                if (password.length >= 6) strength++;
                if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
                if (/\d/.test(password)) strength++;
                if (/[!@#$%^&*]/.test(password)) strength++;
                
                strengthBar.removeClass('strength-weak strength-medium strength-strong');
                
                if (strength <= 1) {
                    strengthBar.addClass('strength-weak').css('width', '33%');
                } else if (strength <= 2) {
                    strengthBar.addClass('strength-medium').css('width', '66%');
                } else {
                    strengthBar.addClass('strength-strong').css('width', '100%');
                }
                
                checkPasswordMatch();
            });
            
            // 密码确认验证
            $("#confirmPassword").on("input", checkPasswordMatch);
            
            function checkPasswordMatch() {
                const password = $("#password").val();
                const confirmPassword = $("#confirmPassword").val();
                const $matchMsg = $("#passwordMatch");
                
                if (confirmPassword === "") {
                    $matchMsg.text("");
                    return;
                }
                
                if (password === confirmPassword) {
                    $matchMsg.text("密码匹配").removeClass("validation-error").addClass("validation-success");
                } else {
                    $matchMsg.text("密码不匹配").removeClass("validation-success").addClass("validation-error");
                }
            }
            
            // 手机号验证
            $("#tel").on("input", function() {
                const phone = $(this).val();
                const $phoneMsg = $("#phoneValidation");
                
                if (phone === "") {
                    $phoneMsg.text("");
                    return;
                }
                
                if (!/^1[3-9]\d{9}$/.test(phone)) {
                    $phoneMsg.text("请输入正确的手机号").removeClass("validation-success").addClass("validation-error");
                } else {
                    $phoneMsg.text("手机号格式正确").removeClass("validation-error").addClass("validation-success");
                }
            });
            
            // 邮箱验证
            $("#email").on("input", function() {
                const email = $(this).val();
                const $emailMsg = $("#emailValidation");
                
                if (email === "") {
                    $emailMsg.text("");
                    return;
                }
                
                if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                    $emailMsg.text("请输入正确的邮箱地址").removeClass("validation-success").addClass("validation-error");
                } else {
                    $emailMsg.text("邮箱格式正确").removeClass("validation-error").addClass("validation-success");
                }
            });
            
            // 表单提交验证
            $("#registerForm").on("submit", function(e) {
                const submitBtn = $(".btn-register");
                submitBtn.html('<i class="fas fa-spinner fa-spin me-2"></i>注册中...');
                submitBtn.prop('disabled', true);
                
                // 简单验证
                let isValid = true;
                $(".form-control[required]").each(function() {
                    if ($(this).val().trim() === "") {
                        isValid = false;
                        $(this).focus();
                        return false;
                    }
                });
                
                if (!isValid) {
                    e.preventDefault();
                    submitBtn.html('注册账户');
                    submitBtn.prop('disabled', false);
                }
            });
        });
        
        function sendVerificationCode() {
            const phone = $("#tel").val();
            const $btn = $("#sendCodeBtn");
            
            if (!/^1[3-9]\d{9}$/.test(phone)) {
                alert("请先输入正确的手机号");
                return;
            }
            
            // 开始倒计时
            let countdown = 60;
            $btn.prop('disabled', true);
            
            const timer = setInterval(function() {
                $btn.text(`${countdown}秒后重试`);
                countdown--;
                
                if (countdown < 0) {
                    clearInterval(timer);
                    $btn.text('获取验证码');
                    $btn.prop('disabled', false);
                }
            }, 1000);
            
            // 模拟发送验证码
            setTimeout(function() {
                alert("验证码已发送，请查收短信");
            }, 500);
        }
    </script>
</body>
</html>