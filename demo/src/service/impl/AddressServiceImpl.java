package service.impl;

import dao.IAddressDao;
import dao.impl.AddressDaoImpl;
import entity.Address;
import service.IAddressService;

import java.util.List;

public class AddressServiceImpl implements IAddressService {
    private IAddressDao addressDao = new AddressDaoImpl();

    @Override
    public int addAddress(Address address) {
        return addressDao.insert(address);
    }

    @Override
    public void updateAddress(Address address) {
        addressDao.update(address);
    }

    @Override
    public void deleteAddress(int id) {
        addressDao.delete(id);
    }

    @Override
    public Address getAddressById(int id) {
        return addressDao.getById(id);
    }

    @Override
    public List<Address> getAddressesByCustomerId(int customerId) {
        return addressDao.getByCustomerId(customerId);
    }

    @Override
    public Address getDefaultAddress(int customerId) {
        return addressDao.getDefaultAddress(customerId);
    }

    @Override
    public void setDefaultAddress(int addressId, int customerId) {
        addressDao.setDefault(addressId, customerId);
    }
} 