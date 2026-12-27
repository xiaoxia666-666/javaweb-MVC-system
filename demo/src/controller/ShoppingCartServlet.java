package controller;

import entity.Goods;
import entity.GoodsItem;
import service.impl.GoodsServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * 继承HttpServlet
 * 控制层
 *
 * @WebServlet 一是在容器注册，二是产生该servlet对象（ new）
 * urlPatterns:客户（请求）的网址，请求时会进行地址拼接   http://localhost:8080/****
 */
@WebServlet(urlPatterns = "/ShoppingCart")
public class ShoppingCartServlet extends HttpServlet {
    //    调用服务层
    private GoodsServiceImpl gsi=  new GoodsServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        if (session.getAttribute("customer") == null) {
            resp.sendRedirect("login");
        } else {
            // 原购物车处理逻辑
            GoodsItem goodsItem = null;
            Goods goods = null;
            List<GoodsItem> goodsItemList = new ArrayList<>();
            for (int i = 90005; i <= 90009; i++) {
                goodsItem = new GoodsItem();
                goodsItem.setNum(i % 1000 + 3);
                goods = gsi.findById(i);
                goodsItem.setGoods(goods);
                goodsItem.setGoodsId(goods.getId());
                goodsItemList.add(goodsItem);
            }
            session.setAttribute("goodsList", goodsItemList);
            req.getRequestDispatcher("ShoppingCart.jsp").forward(req, resp);
        }
    }

}