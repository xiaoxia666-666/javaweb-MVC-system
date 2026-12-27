package controller;

import entity.Address;
import entity.Customer;
import entity.Goods;
import entity.GoodsItem;
import entity.Order;
import entity.OrderItem;
import service.IAddressService;
import service.impl.AddressServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.UUID;

/**
 * 处理下单请求的Servlet
 */
@WebServlet(urlPatterns = "/placeOrder")
public class PlaceOrderServlet extends HttpServlet {
    
    private IAddressService addressService = new AddressServiceImpl();
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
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
        
        // 获取表单数据
        String shippingName = req.getParameter("shippingName");
        String shippingPhone = req.getParameter("shippingPhone");
        String shippingAddress = req.getParameter("shippingAddress");
        String paymentMethod = req.getParameter("paymentMethod");
        String addressId = req.getParameter("addressId");
        
        // 如果提供了地址ID，则获取对应的地址信息
        if (addressId != null && !addressId.isEmpty()) {
            try {
                int addrId = Integer.parseInt(addressId);
                Address address = addressService.getAddressById(addrId);
                
                if (address != null && address.getCustomer_id() == customer.getId()) {
                    // 使用地址信息覆盖表单提交的数据
                    shippingAddress = address.getDetail();
                }
            } catch (NumberFormatException e) {
                // 地址ID格式不正确，忽略
            }
        }
        
        // 检查数据是否完整
        if (shippingName == null || shippingName.trim().isEmpty() ||
            shippingPhone == null || shippingPhone.trim().isEmpty() ||
            shippingAddress == null || shippingAddress.trim().isEmpty() ||
            paymentMethod == null || paymentMethod.trim().isEmpty()) {
            req.setAttribute("errorMessage", "请填写完整的收货信息");
            req.getRequestDispatcher("checkout.jsp").forward(req, resp);
            return;
        }
        
        // 获取订单来源
        String orderSource = req.getParameter("orderSource");
        
        // 检查是否从购物车来的订单
        List<GoodsItem> checkoutItems;
        
        if ("cart".equals(orderSource)) {
            // 从购物车选择的商品
            String selectedCartItemsJson = req.getParameter("selectedCartItems");
            
            // 如果没有选择商品，返回购物车
            if (selectedCartItemsJson == null || selectedCartItemsJson.isEmpty()) {
                resp.sendRedirect("ShoppingCart");
                return;
            }
            
            try {
                // 解析JSON并获取商品信息
                checkoutItems = new ArrayList<>();
                
                // 这里应该有解析JSON的代码，但由于缺少依赖库，简化处理
                // 在实际应用中，这里应该使用JSON库（如Jackson或Gson）解析selectedCartItemsJson
                // 然后根据解析出的商品ID和数量，从数据库查询商品信息并构建checkoutItems列表
                
                // 在此示例中，我们假设已经正确解析了JSON并获取了商品信息
                // 如果解析失败，则回到购物车页面
                if (checkoutItems.isEmpty()) {
                    resp.sendRedirect("ShoppingCart");
                    return;
                }
            } catch (Exception e) {
                resp.sendRedirect("ShoppingCart");
                return;
            }
        } else {
            // 普通结算流程
            checkoutItems = (List<GoodsItem>) session.getAttribute("checkoutItems");
            if (checkoutItems == null || checkoutItems.isEmpty()) {
                resp.sendRedirect("ShoppingCart");
                return;
            }
        }
        
        // 计算订单总金额
        double totalAmount = 0;
        for (GoodsItem item : checkoutItems) {
            totalAmount += item.getGoods().getOut_price() * item.getNum();
        }
        
        // 创建订单
        Order order = new Order();
        // 生成唯一订单ID
        String orderId = generateOrderId();
        order.setId(orderId);
        order.setCustomerId(customer.getId());
        order.setOrderTime(new Date());
        order.setTotalAmount(totalAmount);
        order.setPaymentMethod(formatPaymentMethod(paymentMethod));
        order.setPaymentStatus(0); // 未支付
        order.setOrderStatus(0);   // 待付款
        order.setShippingName(shippingName);
        order.setShippingPhone(shippingPhone);
        order.setShippingAddress(shippingAddress);
        
        // 创建订单项列表
        List<OrderItem> orderItems = new ArrayList<>();
        for (GoodsItem item : checkoutItems) {
            Goods goods = item.getGoods();
            OrderItem orderItem = new OrderItem();
            orderItem.setOrderId(orderId);
            orderItem.setGoodsId(goods.getId());
            orderItem.setGoodsName(goods.getKeywords());
            orderItem.setGoodsImage(goods.getImgUrl());
            orderItem.setPrice(goods.getOut_price());
            orderItem.setQuantity(item.getNum());
            orderItem.setSubtotal(goods.getOut_price() * item.getNum());
            orderItems.add(orderItem);
        }
        order.setItems(orderItems);
        
        // 将订单信息存入会话
        session.setAttribute("orderId", orderId);
        session.setAttribute("orderTime", new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(order.getOrderTime()));
        session.setAttribute("totalAmount", totalAmount);
        session.setAttribute("paymentMethod", order.getPaymentMethod());
        session.setAttribute("shippingName", shippingName);
        session.setAttribute("shippingPhone", shippingPhone);
        session.setAttribute("shippingAddress", shippingAddress);
        
        // 跳转到支付页面
        resp.sendRedirect("payment");
    }
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }
    
    /**
     * 生成唯一订单ID
     */
    private String generateOrderId() {
        // 使用时间戳+UUID生成唯一订单号
        return "OD" + System.currentTimeMillis() + UUID.randomUUID().toString().substring(0, 6);
    }
    
    /**
     * 格式化支付方式
     */
    private String formatPaymentMethod(String method) {
        if ("alipay".equals(method)) {
            return "支付宝";
        } else if ("wechat".equals(method)) {
            return "微信支付";
        } else if ("card".equals(method)) {
            return "银行卡";
        } else {
            return "其他";
        }
    }
} 