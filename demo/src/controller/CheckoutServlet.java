package controller;

import entity.Address;
import entity.Customer;
import service.IAddressService;
import service.impl.AddressServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * 处理结算页面的Servlet
 */
@WebServlet(urlPatterns = "/checkout")
public class CheckoutServlet extends HttpServlet {
    
    private IAddressService addressService = new AddressServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取会话
        HttpSession session = req.getSession();
        
        // 检查用户是否已登录
        Customer customer = (Customer) session.getAttribute("customer");
        if (customer == null) {
            // 未登录，重定向到登录页
            resp.sendRedirect("login");
            return;
        }
        
        // 检查是否有结算商品
        if (session.getAttribute("checkoutItems") == null) {
            // 没有结算商品，重定向到购物车
            resp.sendRedirect("ShoppingCart");
            return;
        }
        
        // 获取用户的地址列表
        List<Address> addressList = addressService.getAddressesByCustomerId(customer.getId());
        
        // 将地址列表存入会话
        session.setAttribute("addressList", addressList);
        
        // 转发到结算页面
        req.getRequestDispatcher("checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
} 