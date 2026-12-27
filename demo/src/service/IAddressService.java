package service;

import entity.Address;
import java.util.List;

public interface IAddressService {
    // 新增地址
    int addAddress(Address address);
    
    // 更新地址
    void updateAddress(Address address);
    
    // 删除地址
    void deleteAddress(int id);
    
    // 根据ID获取地址
    Address getAddressById(int id);
    
    // 获取用户的所有地址
    List<Address> getAddressesByCustomerId(int customerId);
    
    // 获取用户的默认地址
    Address getDefaultAddress(int customerId);
    
    // 设置默认地址
    void setDefaultAddress(int addressId, int customerId);
} 