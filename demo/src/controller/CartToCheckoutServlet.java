package controller;

import entity.Customer;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * 处理从购物车到结算页面的请求
 */
@WebServlet("/cartToCheckout")
public class CartToCheckoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        // 检查用户是否登录
        if (customer == null) {
            // 未登录，跳转到登录页面
            response.sendRedirect("login");
            return;
        }
        
        // 获取购物车 - 在此系统中，购物车是一个List集合
        List<?> cart = (List<?>) session.getAttribute("cart");
        
        // 检查购物车是否为空
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("ShoppingCart");
            return;
        }
        
        // 获取选中的商品ID
        String[] selectedIds = request.getParameterValues("selectedIds");
        
        // 检查是否有选中的商品
        if (selectedIds == null || selectedIds.length == 0) {
            response.sendRedirect("ShoppingCart");
            return;
        }
        
        // 筛选出选中的商品
        List<Object> selectedItems = new ArrayList<>();
        double totalPrice = 0.0;
        
        // 处理所选商品（这里假设购物车中的商品对象有getGoods()和getNum()方法）
        for (String idStr : selectedIds) {
            try {
                int id = Integer.parseInt(idStr);
                
                // 遍历购物车中的所有商品
                for (Object cartItemObj : cart) {
                    // 在这里我们不知道确切的购物车项类型，所以使用反射获取必要的信息
                    try {
                        // 获取商品对象和数量
                        Object goodsObj = cartItemObj.getClass().getMethod("getGoods").invoke(cartItemObj);
                        int num = (int) cartItemObj.getClass().getMethod("getNum").invoke(cartItemObj);
                        
                        // 获取商品ID和价格
                        int goodsId = (int) goodsObj.getClass().getMethod("getId").invoke(goodsObj);
                        double price = (double) goodsObj.getClass().getMethod("getOut_price").invoke(goodsObj);
                        
                        if (goodsId == id) {
                            selectedItems.add(cartItemObj);
                            totalPrice += price * num;
                            break;
                        }
                    } catch (Exception e) {
                        // 忽略反射错误
                        System.out.println("反射获取商品信息出错: " + e.getMessage());
                    }
                }
            } catch (NumberFormatException e) {
                // 忽略非数字ID
            }
        }
        
        // 将选中的商品存入会话，供结算页面使用
        session.setAttribute("checkoutItems", selectedItems);
        session.setAttribute("cartTotalPrice", totalPrice);
        session.setAttribute("orderSource", "cart"); // 标记订单来源为购物车
        
        // 转发到结算页面
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // GET请求重定向到购物车页面
        response.sendRedirect("ShoppingCart");
    }
} 