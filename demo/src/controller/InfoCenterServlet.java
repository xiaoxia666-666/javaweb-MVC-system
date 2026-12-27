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

@WebServlet(urlPatterns = "/infoCenter")
public class InfoCenterServlet extends HttpServlet {
    private IAddressService addressService = new AddressServiceImpl();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        if (customer == null) {
            req.getRequestDispatcher("/login").forward(req, resp);
        } else {
            // 加载用户的地址列表
            List<Address> addressList = addressService.getAddressesByCustomerId(customer.getId());
            
            // 将地址列表存储在请求属性中，而不是会话中
            // 这样确保每次访问个人中心页面都会获取最新的地址列表
            req.setAttribute("addressList", addressList);
            
            req.getRequestDispatcher("infoCenter.jsp").forward(req, resp);
        }
    }
}