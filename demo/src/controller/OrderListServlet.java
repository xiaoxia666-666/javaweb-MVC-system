package controller;

import entity.Customer;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 处理订单列表请求的Servlet
 */
@WebServlet(urlPatterns = {"/orderList", "/orderDetail"})
public class OrderListServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 设置字符编码
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        // 获取会话
        HttpSession session = req.getSession();
        
        // 检查用户是否已登录
        Customer customer = (Customer) session.getAttribute("customer");
        if (customer == null) {
            resp.sendRedirect("login");
            return;
        }
        
        // 处理订单详情请求
        String orderId = req.getParameter("id");
        if (orderId != null && !orderId.isEmpty()) {
            // 将订单ID添加到请求属性
            req.setAttribute("orderId", orderId);
            
            // 在实际应用中，这里应该从数据库查询订单详情
            // 由于简化处理，这里使用会话中现有的订单数据
            
            // 判断是否来自支付页面
            String fromPayment = req.getParameter("fromPayment");
            if ("true".equals(fromPayment)) {
                req.setAttribute("fromPayment", true);
            }
            
            // 转发到订单列表页面（会显示特定订单）
            req.getRequestDispatcher("/orderList.jsp").forward(req, resp);
            return;
        }
        
        // 处理订单列表请求
        // 在实际应用中，这里应该查询用户的所有订单
        // 由于简化处理，这里使用静态示例数据
        
        // 转发到订单列表页面
        req.getRequestDispatcher("/orderList.jsp").forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
} 