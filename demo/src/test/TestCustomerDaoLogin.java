package test;

import dao.impl.CustomerDaoImpl;
import entity.Customer;

public class TestCustomerDaoLogin {
    public static void main(String[] args) {
        CustomerDaoImpl customerDao = new CustomerDaoImpl();
        String username = "zhan";
        String password = "123456";

        Customer customer = customerDao.login(username, password);
        if (customer != null) {
            System.out.println("DAO层登录成功，用户：" + customer.getUsername());
        } else {
            System.out.println("DAO层登录失败，请检查账号和密码。");
        }
    }
}