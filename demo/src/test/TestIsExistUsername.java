package test;

import service.impl.CustomerServiceImpl;

public class TestIsExistUsername {
    public static void main(String[] args) {
        CustomerServiceImpl customerService = new CustomerServiceImpl();
        String username = "admin";
        boolean isExist = customerService.isExist(username);
        if (isExist) {
            System.out.println("账号已存在");
        } else {
            System.out.println("账号可使用");
        }
    }
}