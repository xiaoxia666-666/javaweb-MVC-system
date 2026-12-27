package test;

import entity.Goods;
import service.impl.GoodsServiceImpl;

import java.util.HashMap;
import java.util.List;

public class TestFindKeyword{
    public static void main(String[] args) {
        GoodsServiceImpl goodsService = new GoodsServiceImpl();
        HashMap<String, Object> prop = new HashMap<>();
        prop.put("keywords", "红色");
        List<Goods> goodsList = goodsService.findAll(prop);
        for (Goods g : goodsList) {
            System.out.println(g);
        }
    }
}