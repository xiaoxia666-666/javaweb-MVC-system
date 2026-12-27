package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * 处理支付页面请求的Servlet
 */
@WebServlet(urlPatterns = "/payment")
public class PaymentServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 设置字符编码
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        // 获取会话
        HttpSession session = req.getSession();
        
        // 检查用户是否已登录
        if (session.getAttribute("customer") == null) {
            resp.sendRedirect("login");
            return;
        }
        
        // 检查是否有订单信息
        if (session.getAttribute("orderId") == null) {
            resp.sendRedirect("checkout");
            return;
        }
        
        // 转发到支付页面
        req.getRequestDispatcher("payment.jsp").forward(req, resp);
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
} 