<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <script src="js/jquery-1.10.2.js"></script>
    <script src="js/bootstrap.min.js"></script>
    <script src="js/echarts.min.js"></script>
    <title>登录</title>
</head>
<body>
<div class="container">
    <div class="row clearfix">
        <form class="form-horizontal" role="form" action="/upload" method="POST"       enctype="multipart/form-data">
            <!--头像-->
            <div class="form-group">
                <label for="cusImg" class="col-sm-4 control-label">头像</label>
                <div class="col-sm-6">
                    <img th:src="'/images/'+${session.customer.imgUrl}">
                    <input type="file" class="form-control" id="cusImg" name="cusImg"/>
                </div>
            </div>
            <div class="form-group">
                <div class="col-sm-offset-4 col-sm-5  text-center">
                    <button type="submit" class="btn btn-default btn-block btn-primary">上传头像
                    </button>
                </div>
            </div>
        </form>

    </div>
</div>
</body>
</html>
