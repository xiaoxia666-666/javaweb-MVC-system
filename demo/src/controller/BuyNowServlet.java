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
 * 立即购买Servlet
 */
@WebServlet(urlPatterns = "/buyNow")
public class BuyNowServlet extends HttpServlet {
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
            
            // 创建临时购物车，只包含要购买的商品
            List<GoodsItem> checkoutItems = new ArrayList<>();
            
            // 创建购物项
            GoodsItem item = new GoodsItem();
            item.setGoodsId(id);
            item.setGoods(product);
            item.setNum(num);
            checkoutItems.add(item);
            
            // 将临时购物车放入session
            session.setAttribute("checkoutItems", checkoutItems);
            
            // 跳转到结算页面
            resp.sendRedirect("checkout");
        } catch (NumberFormatException e) {
            // ID或数量格式不正确，重定向到首页
            resp.sendRedirect("index");
        }
    }
} 