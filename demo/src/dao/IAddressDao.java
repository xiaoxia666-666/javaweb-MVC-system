package dao;

import entity.Address;
import java.util.List;

public interface IAddressDao {
    // 新增地址
    int insert(Address address);
    
    // 更新地址
    void update(Address address);
    
    // 删除地址
    void delete(int id);
    
    // 根据ID获取地址
    Address getById(int id);
    
    // 获取用户的所有地址
    List<Address> getByCustomerId(int customerId);
    
    // 获取用户的默认地址
    Address getDefaultAddress(int customerId);
    
    // 设置默认地址
    void setDefault(int addressId, int customerId);
} 