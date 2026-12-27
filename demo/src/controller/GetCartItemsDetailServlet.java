package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.lang.reflect.Method;

/**
 * 处理从购物车选中的商品，返回详细信息的Servlet
 * 此Servlet不再使用，我们直接使用CartToCheckoutServlet处理
 */
@WebServlet("/getCartItemsDetail")
public class GetCartItemsDetailServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置响应类型
        response.setContentType("text/html;charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        
        // 返回一个提示信息，提醒用户不再使用此接口
        response.getWriter().write("<div class=\"text-center py-5\">" +
                "<h5 class=\"text-muted\">该功能已更新，请刷新页面重试</h5>" +
                "<a href=\"ShoppingCart\" class=\"btn btn-primary mt-3\">返回购物车</a>" +
                "</div>");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 不支持GET请求
        response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED, "不支持GET请求");
    }
} 