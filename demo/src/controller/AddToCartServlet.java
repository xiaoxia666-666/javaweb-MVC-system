package controller;

import entity.Goods;
import entity.GoodsItem;
import service.impl.GoodsServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * 加入购物车Servlet
 */
@WebServlet(urlPatterns = "/addToCart")
public class AddToCartServlet extends HttpServlet {
    private GoodsServiceImpl goodsService = new GoodsServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取参数
        String idStr = req.getParameter("id");
        String numStr = req.getParameter("num");
        
        if (idStr == null || idStr.trim().isEmpty()) {
            // 如果没有提供ID，重定向到首页
            resp.sendRedirect("index");
            return;
        }
        
        try {
            int id = Integer.parseInt(idStr);
            int num = numStr != null && !numStr.trim().isEmpty() ? Integer.parseInt(numStr) : 1;
            
            // 确保数量为正数
            if (num <= 0) {
                num = 1;
            }
            
            // 获取商品信息
            Goods product = goodsService.findById(id);
            
            if (product == null) {
                // 如果商品不存在，重定向到首页
                resp.sendRedirect("index");
                return;
            }
            
            // 获取session
            HttpSession session = req.getSession();
            
            // 获取购物车
            List<GoodsItem> cart = (List<GoodsItem>) session.getAttribute("cart");
            
            // 如果购物车为空，创建新购物车
            if (cart == null) {
                cart = new ArrayList<>();
            }
            
            // 检查商品是否已在购物车中
            boolean found = false;
            for (GoodsItem item : cart) {
                if (item.getGoodsId() == id) {
                    // 如果商品已在购物车中，增加数量
                    item.setNum(item.getNum() + num);
                    found = true;
                    break;
                }
            }
            
            // 如果商品不在购物车中，添加新商品项
            if (!found) {
                GoodsItem item = new GoodsItem();
                item.setGoodsId(id);
                item.setGoods(product);
                item.setNum(num);
                cart.add(item);
            }
            
            // 更新购物车到session
            session.setAttribute("cart", cart);
            
            // 跳转回商品详情页
            resp.sendRedirect("productDetail?id=" + id);
        } catch (NumberFormatException e) {
            // ID或数量格式不正确，重定向到首页
            resp.sendRedirect("index");
        }
    }
} 