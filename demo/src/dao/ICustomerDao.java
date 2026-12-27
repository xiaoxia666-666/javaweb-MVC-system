package dao;

import entity.Customer;

public interface ICustomerDao {
    int insert(Customer customer);

    Customer login(String u, String p);

    boolean isExist(String un);

    boolean isExistTel(String tel);

    boolean isExistEmail(String email);

    void update(Customer customer);

    void updateInfo(Customer customer);

    void updateProfile(Customer customer);
}




