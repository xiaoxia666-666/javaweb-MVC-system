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

@WebServlet(urlPatterns = "/address/*")
public class AddressServlet extends HttpServlet {
    private IAddressService addressService = new AddressServiceImpl();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        
        // 根据路径处理不同请求
        if (pathInfo == null || pathInfo.equals("/") || pathInfo.equals("/list")) {
            listAddresses(req, resp);
        } else if (pathInfo.equals("/add")) {
            showAddForm(req, resp);
        } else if (pathInfo.equals("/edit")) {
            showEditForm(req, resp);
        } else if (pathInfo.equals("/delete")) {
            deleteAddress(req, resp);
        } else if (pathInfo.equals("/default")) {
            setDefaultAddress(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        
        if (pathInfo == null || pathInfo.equals("/")) {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
        } else if (pathInfo.equals("/add")) {
            addAddress(req, resp);
        } else if (pathInfo.equals("/edit")) {
            updateAddress(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
    
    // 显示用户所有地址
    private void listAddresses(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        if (customer == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        List<Address> addressList = addressService.getAddressesByCustomerId(customer.getId());
        req.setAttribute("addressList", addressList);
        req.getRequestDispatcher("/addressList.jsp").forward(req, resp);
    }
    
    // 显示添加地址表单
    private void showAddForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/addressForm.jsp").forward(req, resp);
    }
    
    // 显示编辑地址表单
    private void showEditForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String addressId = req.getParameter("id");
        
        if (addressId == null || addressId.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/address/list");
            return;
        }
        
        Address address = addressService.getAddressById(Integer.parseInt(addressId));
        
        if (address == null) {
            resp.sendRedirect(req.getContextPath() + "/address/list");
            return;
        }
        
        req.setAttribute("address", address);
        req.getRequestDispatcher("/addressForm.jsp").forward(req, resp);
    }
    
    // 处理添加地址
    private void addAddress(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        if (customer == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        try {
            Address address = new Address();
            address.setProvince_id(Integer.parseInt(req.getParameter("province_id")));
            address.setCity_id(Integer.parseInt(req.getParameter("city_id")));
            address.setRegion_id(Integer.parseInt(req.getParameter("region_id")));
            address.setDetail(req.getParameter("detail"));
            address.setTown_id(Integer.parseInt(req.getParameter("town_id")));
            address.setStreet_id(Integer.parseInt(req.getParameter("street_id")));
            address.setPostcode(req.getParameter("postcode"));
            address.setCustomer_id(customer.getId());
            
            // 是否设为默认地址
            String isDefault = req.getParameter("isDefault");
            address.setIsDefault(isDefault != null && isDefault.equals("on") ? "1" : "0");
            
            // 添加地址
            int addressId = addressService.addAddress(address);
            
            // 设置成功消息
            session.setAttribute("success", "收货地址添加成功！");
            
            // 判断请求来源
            String referer = req.getHeader("Referer");
            if (referer != null && referer.contains("editProfile.jsp")) {
                // 如果来自编辑资料页面，重定向回编辑资料页面
                resp.sendRedirect(req.getContextPath() + "/editProfile.jsp");
            } else {
                // 重定向到地址列表
                resp.sendRedirect(req.getContextPath() + "/address/list");
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "添加地址失败：" + e.getMessage());
            req.getRequestDispatcher("/addressForm.jsp").forward(req, resp);
        }
    }
    
    // 处理更新地址
    private void updateAddress(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        if (customer == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        try {
            int addressId = Integer.parseInt(req.getParameter("id"));
            Address address = addressService.getAddressById(addressId);
            
            if (address == null || address.getCustomer_id() != customer.getId()) {
                resp.sendRedirect(req.getContextPath() + "/address/list");
                return;
            }
            
            address.setProvince_id(Integer.parseInt(req.getParameter("province_id")));
            address.setCity_id(Integer.parseInt(req.getParameter("city_id")));
            address.setRegion_id(Integer.parseInt(req.getParameter("region_id")));
            address.setDetail(req.getParameter("detail"));
            address.setTown_id(Integer.parseInt(req.getParameter("town_id")));
            address.setStreet_id(Integer.parseInt(req.getParameter("street_id")));
            address.setPostcode(req.getParameter("postcode"));
            
            // 是否设为默认地址
            String isDefault = req.getParameter("isDefault");
            address.setIsDefault(isDefault != null && isDefault.equals("on") ? "1" : "0");
            
            addressService.updateAddress(address);
            
            // 重定向到地址列表
            resp.sendRedirect(req.getContextPath() + "/address/list");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "更新地址失败：" + e.getMessage());
            req.getRequestDispatcher("/addressForm.jsp").forward(req, resp);
        }
    }
    
    // 处理删除地址
    private void deleteAddress(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        if (customer == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String addressId = req.getParameter("id");
        
        if (addressId != null && !addressId.isEmpty()) {
            try {
                int id = Integer.parseInt(addressId);
                Address address = addressService.getAddressById(id);
                
                if (address != null && address.getCustomer_id() == customer.getId()) {
                    addressService.deleteAddress(id);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        resp.sendRedirect(req.getContextPath() + "/address/list");
    }
    
    // 设置默认地址
    private void setDefaultAddress(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Customer customer = (Customer) session.getAttribute("customer");
        
        if (customer == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        
        String addressId = req.getParameter("id");
        
        if (addressId != null && !addressId.isEmpty()) {
            try {
                int id = Integer.parseInt(addressId);
                Address address = addressService.getAddressById(id);
                
                if (address != null && address.getCustomer_id() == customer.getId()) {
                    addressService.setDefaultAddress(id, customer.getId());
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        
        resp.sendRedirect(req.getContextPath() + "/address/list");
    }
} 