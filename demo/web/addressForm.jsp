<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty address ? '添加' : '编辑'}收货地址 - 小夏商店</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap-icons.css">
    <style>
        .address-form-card {
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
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
    </style>
</head>
<body>
    <!-- 导航栏 -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand fs-4 fw-bold text-white" href="${pageContext.request.contextPath}/index">小夏商店</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <c:choose>
                        <c:when test="${sessionScope.customer==null}">
                            <li class="nav-item">
                                <a class="nav-link text-white" href="${pageContext.request.contextPath}/login">登录</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="${pageContext.request.contextPath}/reg">注册</a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="${pageContext.request.contextPath}/index">欢迎您：${sessionScope.customer.username}</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link text-white" href="${pageContext.request.contextPath}/logout">退出</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                    <li>
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/ShoppingCart">
                            我的购物车
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-white" href="${pageContext.request.contextPath}/infoCenter">个人中心</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 面包屑导航 -->
    <div class="container mt-3">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/index">首页</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/infoCenter">个人中心</a></li>
                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/address/list">收货地址</a></li>
                <li class="breadcrumb-item active" aria-current="page">${empty address ? '添加' : '编辑'}收货地址</li>
            </ol>
        </nav>
    </div>

    <!-- 地址表单内容 -->
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card address-form-card">
                    <div class="card-header bg-white py-3">
                        <h4 class="mb-0">${empty address ? '添加' : '编辑'}收货地址</h4>
                    </div>
                    <div class="card-body">
                        <!-- 显示错误消息 -->
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger" role="alert">
                                ${error}
                            </div>
                        </c:if>

                        <form action="${pageContext.request.contextPath}/address/${empty address ? 'add' : 'edit'}" method="post">
                            <c:if test="${not empty address}">
                                <input type="hidden" name="id" value="${address.id}">
                            </c:if>

                            <!-- 省市区级联选择 -->
                            <div class="row mb-3">
                                <div class="col-md-4">
                                    <label for="province_id" class="form-label required-field">省份</label>
                                    <select class="form-select" id="province_id" name="province_id" required>
                                        <option value="">请选择省份</option>
                                        <option value="10000" ${address.province_id == 10000 ? 'selected' : ''}>广东省</option>
                                        <!-- 这里可以从数据库加载更多省份 -->
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="city_id" class="form-label required-field">城市</label>
                                    <select class="form-select" id="city_id" name="city_id" required>
                                        <option value="">请选择城市</option>
                                        <option value="80000" ${address.city_id == 80000 ? 'selected' : ''}>广州市</option>
                                        <option value="80001" ${address.city_id == 80001 ? 'selected' : ''}>深圳市</option>
                                        <!-- 这里可以根据省份动态加载城市 -->
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label for="region_id" class="form-label required-field">区/县</label>
                                    <select class="form-select" id="region_id" name="region_id" required>
                                        <option value="">请选择区/县</option>
                                        <option value="90001" ${address.region_id == 90001 ? 'selected' : ''}>番禺区</option>
                                        <option value="90002" ${address.region_id == 90002 ? 'selected' : ''}>天河区</option>
                                        <option value="90003" ${address.region_id == 90003 ? 'selected' : ''}>荔湾区</option>
                                        <!-- 这里可以根据城市动态加载区县 -->
                                    </select>
                                </div>
                            </div>

                            <!-- 更多地址细节 -->
                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="town_id" class="form-label">镇/街道</label>
                                    <select class="form-select" id="town_id" name="town_id">
                                        <option value="66000" ${address.town_id == 66000 ? 'selected' : ''}>大学城</option>
                                        <!-- 这里可以根据区县动态加载街道 -->
                                    </select>
                                </div>
                                <div class="col-md-6">
                                    <label for="street_id" class="form-label">社区/村</label>
                                    <select class="form-select" id="street_id" name="street_id">
                                        <option value="88000" ${address.street_id == 88000 ? 'selected' : ''}>大学城社区</option>
                                        <!-- 这里可以根据街道动态加载社区 -->
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="detail" class="form-label required-field">详细地址</label>
                                <textarea class="form-control" id="detail" name="detail" rows="3" required>${address.detail}</textarea>
                                <div class="form-text">请填写详细的收货地址信息，如门牌号、楼层、小区等</div>
                            </div>

                            <div class="mb-3">
                                <label for="postcode" class="form-label">邮政编码</label>
                                <input type="text" class="form-control" id="postcode" name="postcode" value="${address.postcode}" placeholder="例如：510000">
                            </div>

                            <div class="mb-3 form-check">
                                <input type="checkbox" class="form-check-input" id="isDefault" name="isDefault" ${address.isDefault == '1' ? 'checked' : ''}>
                                <label class="form-check-label" for="isDefault">设为默认收货地址</label>
                            </div>

                            <div class="text-center mt-4">
                                <a href="${pageContext.request.contextPath}/address/list" class="btn btn-outline-secondary me-2">取消</a>
                                <button type="submit" class="btn btn-save">保存地址</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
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
                    <img src="${pageContext.request.contextPath}/images/contact.png" class="img-fluid" alt="二维码">
                    <p><small>© 2025 小夏商店 版权所有</small></p>
                </div>
            </div>
        </div>
    </footer>

    <script src="${pageContext.request.contextPath}/js/bootstrap.bundle.min.js"></script>
    <script src="${pageContext.request.contextPath}/js/jquery-1.10.2.js"></script>
    <script>
        // 可以在这里添加省市区级联选择的JavaScript代码
        $(function() {
            // 省份变化时加载城市
            $('#province_id').on('change', function() {
                // 动态加载城市的AJAX请求
                // 实际项目中应该根据选择的省份ID请求后端获取对应的城市列表
            });
            
            // 城市变化时加载区县
            $('#city_id').on('change', function() {
                // 动态加载区县的AJAX请求
            });
            
            // 区县变化时加载街道
            $('#region_id').on('change', function() {
                // 动态加载街道的AJAX请求
            });
            
            // 街道变化时加载社区
            $('#town_id').on('change', function() {
                // 动态加载社区的AJAX请求
            });
        });
    </script>
</body>
</html> 