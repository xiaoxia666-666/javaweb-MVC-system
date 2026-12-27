<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${product.keywords} - 商品详情 - 小夏商店</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/bootstrap-icons.css">
    <script src="js/jquery-1.10.2.js"></script>
    <style>
        .product-image {
            max-height: 400px;
            object-fit: contain;
        }
        
        .product-thumb {
            width: 80px;
            height: 80px;
            object-fit: cover;
            cursor: pointer;
            border: 2px solid transparent;
            transition: all 0.3s;
        }
        
        .product-thumb.active {
            border-color: #dc3545;
        }
        
        .price-tag {
            font-size: 1.8rem;
            color: #dc3545;
            font-weight: bold;
        }
        
        .quantity-selector {
            width: 120px;
        }
        
        .tab-content {
            min-height: 300px;
        }
        
        .review-item {
            border-bottom: 1px solid #eee;
            padding-bottom: 1rem;
            margin-bottom: 1rem;
        }
        
        .star-rating {
            color: #ffc107;
        }
        
        .specs-table th {
            width: 30%;
        }
        
        .related-product {
            transition: transform 0.3s;
        }
        
        .related-product:hover {
            transform: translateY(-5px);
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
                    <form class="d-flex me-auto" action="index" method="get">
                        <input
                                type="text"
                                name="keywords"
                                class="form-control me-2"
                                placeholder="搜索商品..."
                                value="${param.keywords}"
                        >
                        <button class="btn btn-danger" type="submit">搜索</button>
                    </form>
                </ul>
            </div>
        </div>
    </nav>

    <!-- 面包屑导航 -->
    <div class="container mt-3">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index">首页</a></li>
                <li class="breadcrumb-item active" aria-current="page">${product.keywords}</li>
            </ol>
        </nav>
    </div>

    <!-- 商品详情 -->
    <div class="container mt-4">
        <div class="row">
            <!-- 商品图片 -->
            <div class="col-md-5">
                <div class="card border-0 shadow-sm mb-3">
                    <div class="card-body text-center p-3">
                        <img src="images/${product.imgUrl}" alt="${product.keywords}" class="img-fluid product-image" id="mainProductImage">
                    </div>
                </div>
                <div class="d-flex justify-content-center mt-2">
                    <!-- 假设有多张商品图片 -->
                    <img src="images/${product.imgUrl}" alt="缩略图1" class="product-thumb me-2 active" onclick="changeImage(this, 'images/${product.imgUrl}')">
                    <img src="images/default1.jpg" alt="缩略图2" class="product-thumb me-2" onclick="changeImage(this, 'images/default1.jpg')">
                    <img src="images/default2.jpg" alt="缩略图3" class="product-thumb" onclick="changeImage(this, 'images/default2.jpg')">
                </div>
            </div>
            
            <!-- 商品信息 -->
            <div class="col-md-7">
                <h2 class="mb-3">${product.keywords}</h2>
                <p class="text-muted mb-3">商品编号：${product.code}</p>
                
                <div class="mb-3">
                    <div class="d-flex align-items-center">
                        <span class="me-2">评分：</span>
                        <div class="star-rating">
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-fill"></i>
                            <i class="bi bi-star-half"></i>
                        </div>
                        <span class="ms-2">(4.5)</span>
                    </div>
                </div>
                
                <div class="mb-3">
                    <span class="price-tag">¥${product.out_price}</span>
                    <small class="text-muted ms-2"><del>¥${product.out_price * 1.2}</del></small>
                </div>
                
                <div class="mb-3">
                    <p>规格：${product.spec}</p>
                </div>
                
                <div class="mb-3">
                    <p>库存：<span class="text-success">${product.stock}件</span></p>
                </div>
                
                <div class="mb-4">
                    <label class="form-label">数量：</label>
                    <div class="input-group quantity-selector">
                        <button class="btn btn-outline-secondary" type="button" id="decreaseQuantity">-</button>
                        <input type="text" class="form-control text-center" value="1" id="quantity" readonly>
                        <button class="btn btn-outline-secondary" type="button" id="increaseQuantity">+</button>
                    </div>
                </div>
                
                <div class="d-flex mb-4">
                    <a href="javascript:void(0)" class="btn btn-outline-danger me-3 px-4 py-2" onclick="addToCart(${product.id})">
                        <i class="bi bi-cart-plus me-2"></i>加入购物车
                    </a>
                    <a href="javascript:void(0)" class="btn btn-danger px-4 py-2" onclick="buyNow(${product.id})">
                        <i class="bi bi-lightning-fill me-2"></i>立即购买
                    </a>
                </div>
                
                <div class="d-flex align-items-center">
                    <button class="btn btn-sm btn-outline-secondary me-3">
                        <i class="bi bi-heart me-1"></i>收藏
                    </button>
                    <button class="btn btn-sm btn-outline-secondary">
                        <i class="bi bi-share me-1"></i>分享
                    </button>
                </div>
            </div>
        </div>
        
        <!-- 商品详情选项卡 -->
        <div class="row mt-5">
            <div class="col-12">
                <ul class="nav nav-tabs" id="productTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="description-tab" data-bs-toggle="tab" data-bs-target="#description" type="button" role="tab" aria-controls="description" aria-selected="true">商品详情</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="specs-tab" data-bs-toggle="tab" data-bs-target="#specs" type="button" role="tab" aria-controls="specs" aria-selected="false">规格参数</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="reviews-tab" data-bs-toggle="tab" data-bs-target="#reviews" type="button" role="tab" aria-controls="reviews" aria-selected="false">用户评价</button>
                    </li>
                </ul>
                <div class="tab-content p-4 border border-top-0 rounded-bottom" id="productTabsContent">
                    <!-- 商品详情内容 -->
                    <div class="tab-pane fade show active" id="description" role="tabpanel" aria-labelledby="description-tab">
                        <h4>商品介绍</h4>
                        <p>${product.keywords} - ${product.spec}</p>
                        <p>这里是商品的详细描述信息。这款产品采用优质材料制作，经久耐用，美观大方。适合各种场合使用，是您的不二之选。</p>
                        <div class="row mt-4">
                            <div class="col-md-6">
                                <img src="images/${product.imgUrl}" class="img-fluid rounded" alt="商品详情图">
                            </div>
                            <div class="col-md-6">
                                <h5>产品特点</h5>
                                <ul>
                                    <li>优质材料，经久耐用</li>
                                    <li>精美设计，美观大方</li>
                                    <li>实用功能，满足需求</li>
                                    <li>售后保障，无忧购物</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    
                    <!-- 规格参数内容 -->
                    <div class="tab-pane fade" id="specs" role="tabpanel" aria-labelledby="specs-tab">
                        <h4>规格参数</h4>
                        <table class="table specs-table">
                            <tbody>
                                <tr>
                                    <th>商品名称</th>
                                    <td>${product.keywords}</td>
                                </tr>
                                <tr>
                                    <th>商品编号</th>
                                    <td>${product.code}</td>
                                </tr>
                                <tr>
                                    <th>商品规格</th>
                                    <td>${product.spec}</td>
                                </tr>
                                <tr>
                                    <th>库存数量</th>
                                    <td>${product.stock}件</td>
                                </tr>
                                <tr>
                                    <th>商品价格</th>
                                    <td>¥${product.out_price}</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    
                    <!-- 用户评价内容 -->
                    <div class="tab-pane fade" id="reviews" role="tabpanel" aria-labelledby="reviews-tab">
                        <h4>用户评价</h4>
                        <div class="row mb-4">
                            <div class="col-md-3 text-center">
                                <div class="display-4 text-danger">4.5</div>
                                <div class="star-rating mb-2">
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-half"></i>
                                </div>
                                <p class="text-muted">共36条评价</p>
                            </div>
                            <div class="col-md-9">
                                <div class="d-flex align-items-center mb-2">
                                    <div class="me-2">5星</div>
                                    <div class="progress flex-grow-1" style="height: 8px;">
                                        <div class="progress-bar bg-danger" role="progressbar" style="width: 75%"></div>
                                    </div>
                                    <div class="ms-2">75%</div>
                                </div>
                                <div class="d-flex align-items-center mb-2">
                                    <div class="me-2">4星</div>
                                    <div class="progress flex-grow-1" style="height: 8px;">
                                        <div class="progress-bar bg-danger" role="progressbar" style="width: 15%"></div>
                                    </div>
                                    <div class="ms-2">15%</div>
                                </div>
                                <div class="d-flex align-items-center mb-2">
                                    <div class="me-2">3星</div>
                                    <div class="progress flex-grow-1" style="height: 8px;">
                                        <div class="progress-bar bg-danger" role="progressbar" style="width: 5%"></div>
                                    </div>
                                    <div class="ms-2">5%</div>
                                </div>
                                <div class="d-flex align-items-center mb-2">
                                    <div class="me-2">2星</div>
                                    <div class="progress flex-grow-1" style="height: 8px;">
                                        <div class="progress-bar bg-danger" role="progressbar" style="width: 3%"></div>
                                    </div>
                                    <div class="ms-2">3%</div>
                                </div>
                                <div class="d-flex align-items-center mb-2">
                                    <div class="me-2">1星</div>
                                    <div class="progress flex-grow-1" style="height: 8px;">
                                        <div class="progress-bar bg-danger" role="progressbar" style="width: 2%"></div>
                                    </div>
                                    <div class="ms-2">2%</div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- 评价列表 -->
                        <div class="review-list">
                            <!-- 评价项 -->
                            <div class="review-item">
                                <div class="d-flex justify-content-between mb-2">
                                    <div>
                                        <strong>张先生</strong>
                                        <span class="star-rating ms-2">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                        </span>
                                    </div>
                                    <div class="text-muted">2023-06-15</div>
                                </div>
                                <p>非常满意的一次购物体验，商品质量很好，包装也很精美，会再次购买！</p>
                            </div>
                            
                            <div class="review-item">
                                <div class="d-flex justify-content-between mb-2">
                                    <div>
                                        <strong>李女士</strong>
                                        <span class="star-rating ms-2">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star"></i>
                                        </span>
                                    </div>
                                    <div class="text-muted">2023-06-10</div>
                                </div>
                                <p>物超所值，质量很好，与描述一致，物流也很快，下次还会继续购买。</p>
                            </div>
                            
                            <div class="review-item">
                                <div class="d-flex justify-content-between mb-2">
                                    <div>
                                        <strong>王先生</strong>
                                        <span class="star-rating ms-2">
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star-fill"></i>
                                            <i class="bi bi-star"></i>
                                            <i class="bi bi-star"></i>
                                        </span>
                                    </div>
                                    <div class="text-muted">2023-06-05</div>
                                </div>
                                <p>产品质量不错，但是发货有点慢，希望下次能改进。</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- 相关商品推荐 -->
        <div class="row mt-5">
            <div class="col-12">
                <h4 class="mb-4">相关商品推荐</h4>
            </div>
            <c:forEach begin="1" end="4">
                <div class="col-md-3 mb-4">
                    <div class="card related-product h-100">
                        <img src="images/default1.jpg" class="card-img-top" alt="相关商品">
                        <div class="card-body">
                            <h6 class="card-title">相关商品名称</h6>
                            <p class="card-text text-danger fw-bold">¥199.00</p>
                            <a href="#" class="btn btn-sm btn-outline-danger w-100">查看详情</a>
                        </div>
                    </div>
                </div>
            </c:forEach>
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
                    <img src="images/contact.png" class="img-fluid" alt="二维码">
                    <p><small>© 2025 小夏商店 版权所有</small></p>
                </div>
            </div>
        </div>
    </footer>

    <script src="js/bootstrap.bundle.min.js"></script>
    <script>
        // 商品图片切换
        function changeImage(thumb, imgSrc) {
            // 移除所有缩略图的active类
            document.querySelectorAll('.product-thumb').forEach(item => {
                item.classList.remove('active');
            });
            
            // 给当前点击的缩略图添加active类
            thumb.classList.add('active');
            
            // 更新主图
            document.getElementById('mainProductImage').src = imgSrc;
        }
        
        // 数量加减
        document.getElementById('decreaseQuantity').addEventListener('click', function() {
            var quantityInput = document.getElementById('quantity');
            var currentValue = parseInt(quantityInput.value);
            if (currentValue > 1) {
                quantityInput.value = currentValue - 1;
            }
        });
        
        document.getElementById('increaseQuantity').addEventListener('click', function() {
            var quantityInput = document.getElementById('quantity');
            var currentValue = parseInt(quantityInput.value);
            var maxStock = ${product.stock};
            if (currentValue < maxStock) {
                quantityInput.value = currentValue + 1;
            } else {
                alert('已达到最大库存数量！');
            }
        });
        
        // 加入购物车
        function addToCart(productId) {
            var quantity = document.getElementById('quantity').value;
            window.location.href = 'addToCart?id=' + productId + '&num=' + quantity;
        }
        
        // 立即购买
        function buyNow(productId) {
            var quantity = document.getElementById('quantity').value;
            window.location.href = 'buyNow?id=' + productId + '&num=' + quantity;
        }
    </script>
</body>
</html>
