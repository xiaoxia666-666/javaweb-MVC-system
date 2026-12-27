package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * 处理支付完成请求的Servlet
 */
@WebServlet(urlPatterns = "/completePayment")
public class CompletePaymentServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 设置字符编码
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        // 获取会话
        HttpSession session = req.getSession();
        
        // 检查用户是否已登录
        if (session.getAttribute("customer") == null) {
            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
            PrintWriter out = resp.getWriter();
            out.print("{\"success\": false, \"message\": \"用户未登录\"}");
            out.flush();
            return;
        }
        
        // 检查是否有订单信息
        String orderId = req.getParameter("orderId");
        String paymentMethod = req.getParameter("paymentMethod");
        
        if (orderId == null || paymentMethod == null) {
            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
            PrintWriter out = resp.getWriter();
            out.print("{\"success\": false, \"message\": \"缺少必要参数\"}");
            out.flush();
            return;
        }
        
        // 模拟更新订单状态
        // 在实际应用中，这里应该更新数据库中的订单状态和支付状态
        
        // 检查是否有订单来源参数
        String orderSource = req.getParameter("orderSource");
        
        // 如果是从购物车来的订单，需要从购物车中移除已购商品
        if ("cart".equals(orderSource)) {
            // 获取结算的商品项
            List<?> checkoutItems = (List<?>) session.getAttribute("checkoutItems");
            if (checkoutItems != null && !checkoutItems.isEmpty()) {
                // 获取购物车
                List<?> cartItems = (List<?>) session.getAttribute("cart");
                
                if (cartItems != null && !cartItems.isEmpty()) {
                    // 创建一个新的购物车列表
                    List<Object> newCart = new ArrayList<>();
                    
                    // 检查哪些商品不在结算列表中
                    for (Object cartItem : cartItems) {
                        boolean shouldKeep = true;
                        
                        try {
                            // 获取购物车项的商品ID
                            Object cartGoods = cartItem.getClass().getMethod("getGoods").invoke(cartItem);
                            int cartGoodsId = (int) cartGoods.getClass().getMethod("getId").invoke(cartGoods);
                            
                            // 检查是否在结算列表中
                            for (Object checkoutItem : checkoutItems) {
                                Object checkoutGoods = checkoutItem.getClass().getMethod("getGoods").invoke(checkoutItem);
                                int checkoutGoodsId = (int) checkoutGoods.getClass().getMethod("getId").invoke(checkoutGoods);
                                
                                if (cartGoodsId == checkoutGoodsId) {
                                    shouldKeep = false;
                                    break;
                                }
                            }
                        } catch (Exception e) {
                            // 忽略反射错误
                            System.out.println("反射获取商品信息出错: " + e.getMessage());
                        }
                        
                        // 如果不在结算列表中，保留
                        if (shouldKeep) {
                            newCart.add(cartItem);
                        }
                    }
                    
                    // 更新购物车
                    session.setAttribute("cart", newCart);
                }
            }
        }
        
        // 清除结算商品会话属性
        session.removeAttribute("checkoutItems");
        
        // 返回成功信息
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();
        out.print("{\"success\": true, \"message\": \"支付成功\"}");
        out.flush();
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }
} 