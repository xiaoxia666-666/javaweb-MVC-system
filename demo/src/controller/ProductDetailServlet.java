package controller;

import entity.Goods;
import service.impl.GoodsServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 商品详情页Servlet
 */
@WebServlet(urlPatterns = "/productDetail")
public class ProductDetailServlet extends HttpServlet {
    private GoodsServiceImpl goodsService = new GoodsServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取商品ID
        String idStr = req.getParameter("id");
        
        if (idStr == null || idStr.trim().isEmpty()) {
            // 如果没有提供ID，重定向到首页
            resp.sendRedirect("index");
            return;
        }
        
        try {
            int id = Integer.parseInt(idStr);
            // 获取商品详情
            Goods product = goodsService.findById(id);
            
            if (product == null) {
                // 如果商品不存在，重定向到首页
                resp.sendRedirect("index");
                return;
            }
            
            // 将商品信息放入请求域
            req.setAttribute("product", product);
            
            // 转发到商品详情页
            req.getRequestDispatcher("productDetail.jsp").forward(req, resp);
            
        } catch (NumberFormatException e) {
            // ID格式不正确，重定向到首页
            resp.sendRedirect("index");
        }
    }
} 