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

@WebServlet(urlPatterns = "/updateProfile")
public class UpdateProfileServlet extends HttpServlet {
    private CustomerServiceImpl customerService = new CustomerServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        Customer currentCustomer = (Customer) session.getAttribute("customer");
        
        if (currentCustomer == null) {
            // 设置错误消息并返回编辑页面，而不是跳转到登录页面
            req.setAttribute("error", "会话已过期，请重新登录");
            req.getRequestDispatcher("editProfile.jsp").forward(req, resp);
            return;
        }

        try {
            // 获取表单数据
            String username = req.getParameter("username");
            String pass = req.getParameter("pass");
            String confirmPass = req.getParameter("confirmPass");
            String tel = req.getParameter("tel");
            String email = req.getParameter("email");
            String gender = req.getParameter("gender");

            // 验证用户名是否已存在（排除当前用户）
            if (!username.equals(currentCustomer.getUsername()) && 
                customerService.isExist(username)) {
                req.setAttribute("error", "该用户名已被使用");
                req.getRequestDispatcher("editProfile.jsp").forward(req, resp);
                return;
            }

            // 验证手机号是否已存在（排除当前用户）
            if (!tel.equals(currentCustomer.getTel()) && 
                customerService.isExistTel(tel)) {
                req.setAttribute("error", "该手机号已被注册");
                req.getRequestDispatcher("editProfile.jsp").forward(req, resp);
                return;
            }
            
            // 验证邮箱是否已存在（排除当前用户）
            if (!email.equals(currentCustomer.getEmail()) && 
                customerService.isExistEmail(email)) {
                req.setAttribute("error", "该邮箱已被注册");
                req.getRequestDispatcher("editProfile.jsp").forward(req, resp);
                return;
            }

            // 验证密码
            if (pass != null && !pass.trim().isEmpty()) {
                if (!pass.equals(confirmPass)) {
                    req.setAttribute("error", "两次输入的密码不一致");
                    req.getRequestDispatcher("editProfile.jsp").forward(req, resp);
                    return;
                }
                currentCustomer.setPass(pass);
            }

            // 更新用户信息（只更新允许修改的字段）
            currentCustomer.setUsername(username);
            currentCustomer.setTel(tel);
            currentCustomer.setEmail(email);
            currentCustomer.setGender(gender);
            // 保持其他字段不变
            // currentCustomer.setRealname(currentCustomer.getRealname());
            // currentCustomer.setIntro(currentCustomer.getIntro());

            // 调用服务层更新数据
            if (customerService.updateProfile(currentCustomer)) {
                // 更新session中的用户信息
                session.setAttribute("customer", currentCustomer);
                // 设置成功消息
                req.setAttribute("success", "个人资料更新成功！");
            } else {
                req.setAttribute("error", "更新失败，请稍后重试");
            }
            
            // 转发回编辑页面
            req.getRequestDispatcher("editProfile.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "更新失败：" + e.getMessage());
            req.getRequestDispatcher("editProfile.jsp").forward(req, resp);
        }
    }
} 