package controller;

import entity.Customer;
import service.impl.CustomerServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = "/doLogin")
public class DoLoginServlet extends HttpServlet {
    private CustomerServiceImpl csi = new CustomerServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String u = req.getParameter("username");
        String p = req.getParameter("pass");
        Customer customer = csi.login(u, p);

        if (customer != null) {
            req.getSession().setAttribute("customer", customer);
            req.setAttribute("message", "登录成功，即将跳转...");
            req.getRequestDispatcher("/login.jsp").forward(req, resp); // 返回登录页显示成功提示
        } else {
            req.setAttribute("message", "密码错误，请重新输入");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}