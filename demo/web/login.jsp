<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>登录页面 - 小夏商店</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Arial', sans-serif;
        }
        
        .login-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .login-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            max-width: 400px;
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
        
        .login-header {
            background: linear-gradient(135deg, #ff4e50, #f9d423);
            color: white;
            text-align: center;
            padding: 2rem 1rem 1rem;
        }
        
        .login-header h3 {
            margin: 0;
            font-weight: 600;
            font-size: 1.8rem;
        }
        
        .login-header p {
            margin: 0.5rem 0 0 0;
            opacity: 0.9;
        }
        
        .login-body {
            padding: 2rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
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
        
        .btn-login {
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
        
        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(255, 78, 80, 0.3);
            color: white;
        }
        
        .alert {
            border-radius: 10px;
            margin-bottom: 1rem;
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .register-link {
            text-align: center;
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px solid #e1e5e9;
        }
        
        .register-link a {
            color: #ff4e50;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s ease;
        }
        
        .register-link a:hover {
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
    </style>
</head>
<body>
    <a href="index" class="brand-logo">🏪 小夏商店</a>
    
    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <h3>欢迎回来</h3>
                <p>请登录您的账户</p>
            </div>
            
            <div class="login-body">
                <!-- 错误消息显示 -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger" role="alert">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        ${error}
                    </div>
                </c:if>
                
                <!-- 成功消息显示 -->
                <div id="message" class="alert ${not empty message ? (message.contains('成功') ? 'alert-success' : 'alert-danger') : 'd-none'}">
                    <c:if test="${not empty message}">
                        <i class="fas fa-check-circle me-2"></i>
                        ${message}
                    </c:if>
                </div>
                
                <form action="/doLogin" method="post" id="loginForm">
                    <div class="form-group">
                        <input type="text" 
                               name="username" 
                               class="form-control" 
                               placeholder="请输入账号/手机/邮箱" 
                               required
                               autocomplete="username">
                    </div>
                    
                    <div class="form-group">
                        <input type="password" 
                               name="pass" 
                               class="form-control" 
                               placeholder="请输入密码" 
                               required
                               autocomplete="current-password">
                    </div>
                    
                    <button type="submit" class="btn btn-login">
                        登录
                    </button>
                </form>
                
                <div class="register-link">
                    <span>还没有账户？</span>
                    <a href="reg">立即注册</a>
                </div>
            </div>
        </div>
    </div>

    <script src="js/jquery-1.10.2.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script>
        $(document).ready(function() {
            // 表单验证和提交效果
            $('#loginForm').on('submit', function(e) {
                const submitBtn = $('.btn-login');
                submitBtn.html('<i class="fas fa-spinner fa-spin me-2"></i>登录中...');
                submitBtn.prop('disabled', true);
            });
            
            // 输入框动画效果
            $('.form-control').on('focus', function() {
                $(this).parent().addClass('focused');
            }).on('blur', function() {
                if (!$(this).val()) {
                    $(this).parent().removeClass('focused');
                }
            });
            
            // 检测是否有成功消息，有则延迟跳转
            const messageDiv = $('#message');
            if (messageDiv.text().includes('成功')) {
                setTimeout(function() {
                    window.location.href = '/index';
                }, 2000);
            }
            
            // 添加键盘快捷键支持
            $(document).on('keypress', function(e) {
                if (e.which === 13 && !$('form').hasClass('submitting')) {
                    $('#loginForm').submit();
                }
            });
        });
    </script>
</body>
</html>