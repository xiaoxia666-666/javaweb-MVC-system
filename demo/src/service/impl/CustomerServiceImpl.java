// src/service/impl/CustomerServiceImpl.java
package service.impl;

import dao.ICustomerDao;
import dao.impl.CustomerDaoImpl;
import entity.Customer;
import service.ICustomerService;

public class CustomerServiceImpl implements ICustomerService {
    private ICustomerDao customerDao = new CustomerDaoImpl();

    @Override
    public int addCustomer(Customer customer) {
        return customerDao.insert(customer);
    }

    // 新增登录服务方法
    public Customer login(String u, String p) {
        return customerDao.login(u, p);
    }

    //异步校验
    public boolean isExist(String un) {
        return customerDao.isExist(un);
    }

    // 新增更新方法
    public int update(Customer customer) {
        customerDao.update(customer);
        return 0;
    }

    // 新增更新个人资料方法
    public boolean updateProfile(Customer customer) {
        try {
            customerDao.updateProfile(customer);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 新增手机号校验方法
    public boolean isExistTel(String tel) {
        return customerDao.isExistTel(tel);
    }

    // 新增邮箱校验方法
    public boolean isExistEmail(String email) {
        return customerDao.isExistEmail(email);
    }
}
