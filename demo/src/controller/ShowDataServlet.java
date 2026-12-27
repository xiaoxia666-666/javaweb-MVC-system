package controller;


import entity.Goods;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;

@WebServlet(urlPatterns = "/ShowData")
public class ShowDataServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("spList", spList());
        req.getRequestDispatcher("ShowData.jsp").forward(req, resp);
    }

    private ArrayList<Goods> spList() {
        ArrayList<Goods> spList = new ArrayList<>();
        for (int i = 1; i <= 6; i++) {
            //产生一件商品
            Goods goods = new Goods();
            // 商品数据写入
            goods.setId(1000 + i);
            goods.setKeywords("居家首选销量大" + i);
            goods.setSpec("居家用品" + i);
            goods.setIn_price(i * 10);
            goods.setStock(11 * i);
            goods.setImgUrl("xh_img1.jpg");
            //将商品添加至商品列表
            spList.add(goods);
        }
//        返回商品列表
        return spList;

//        ArrayList<Goods> goods=new ArrayList<Goods>();
//        for(int i=1;i<=10 ;i++) {
//            Goods sp1 = new Goods();
//            sp1.setId(100 + i);
//            sp1.setKeywords("销量第" + i);
//            sp1.setImgUrl("xh_img1.jpg");
//            sp1.setStock(11 * i);
//            sp1.setIn_price(100 * i);
//
//            Goods.add(sp1);
//        }
//        req.setAttribute("data",sp);
//        req.getRequestDispatcher("ShowData.jsp").forward(req,resp);

    }
}
