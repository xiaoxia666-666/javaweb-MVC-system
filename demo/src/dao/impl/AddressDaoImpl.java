package dao.impl;

import dao.IAddressDao;
import entity.Address;
import static dao.Db.getConn;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AddressDaoImpl implements IAddressDao {

    @Override
    public int insert(Address address) {
        int i = 0;
        String sql = "INSERT INTO address (province_id, city_id, region_id, detail, town_id, street_id, postcode, customer_id, isDefault) VALUES (?,?,?,?,?,?,?,?,?)";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            conn = getConn();
            
            // 如果设置为默认地址，先将该用户的所有地址设为非默认
            if ("1".equals(address.getIsDefault())) {
                resetDefaultAddress(conn, address.getCustomer_id());
            }
            
            prst = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            prst.setInt(1, address.getProvince_id());
            prst.setInt(2, address.getCity_id());
            prst.setInt(3, address.getRegion_id());
            prst.setString(4, address.getDetail());
            prst.setInt(5, address.getTown_id());
            prst.setInt(6, address.getStreet_id());
            prst.setString(7, address.getPostcode());
            prst.setInt(8, address.getCustomer_id());
            prst.setString(9, address.getIsDefault());

            i = prst.executeUpdate();
            
            // 获取自动生成的ID
            if (i > 0) {
                ResultSet rs = prst.getGeneratedKeys();
                if (rs.next()) {
                    i = rs.getInt(1);
                }
                rs.close();
            }
            
            System.out.println("地址插入成功，ID: " + i);
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return i;
    }

    @Override
    public void update(Address address) {
        String sql = "UPDATE address SET province_id=?, city_id=?, region_id=?, detail=?, town_id=?, street_id=?, postcode=?, isDefault=? WHERE id=?";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            conn = getConn();
            
            // 如果设置为默认地址，先将该用户的所有地址设为非默认
            if ("1".equals(address.getIsDefault())) {
                resetDefaultAddress(conn, address.getCustomer_id());
            }
            
            prst = conn.prepareStatement(sql);
            prst.setInt(1, address.getProvince_id());
            prst.setInt(2, address.getCity_id());
            prst.setInt(3, address.getRegion_id());
            prst.setString(4, address.getDetail());
            prst.setInt(5, address.getTown_id());
            prst.setInt(6, address.getStreet_id());
            prst.setString(7, address.getPostcode());
            prst.setString(8, address.getIsDefault());
            prst.setInt(9, address.getId());

            prst.executeUpdate();
            System.out.println("地址更新成功");
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM address WHERE id=?";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setInt(1, id);

            prst.executeUpdate();
            System.out.println("地址删除成功");
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    @Override
    public Address getById(int id) {
        String sql = "SELECT * FROM address WHERE id=?";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        Address address = null;

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setInt(1, id);
            rs = prst.executeQuery();

            if (rs.next()) {
                address = mapResultSetToAddress(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return address;
    }

    @Override
    public List<Address> getByCustomerId(int customerId) {
        String sql = "SELECT * FROM address WHERE customer_id=? ORDER BY isDefault DESC";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        List<Address> addressList = new ArrayList<>();

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setInt(1, customerId);
            rs = prst.executeQuery();

            while (rs.next()) {
                Address address = mapResultSetToAddress(rs);
                addressList.add(address);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return addressList;
    }

    @Override
    public Address getDefaultAddress(int customerId) {
        String sql = "SELECT * FROM address WHERE customer_id=? AND isDefault='1'";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        Address address = null;

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setInt(1, customerId);
            rs = prst.executeQuery();

            if (rs.next()) {
                address = mapResultSetToAddress(rs);
            } else {
                // 如果没有默认地址，返回第一个地址
                sql = "SELECT * FROM address WHERE customer_id=? LIMIT 1";
                prst = conn.prepareStatement(sql);
                prst.setInt(1, customerId);
                rs = prst.executeQuery();
                
                if (rs.next()) {
                    address = mapResultSetToAddress(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return address;
    }

    @Override
    public void setDefault(int addressId, int customerId) {
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            conn = getConn();
            
            // 先将该用户的所有地址设为非默认
            resetDefaultAddress(conn, customerId);
            
            // 将指定地址设为默认
            String sql = "UPDATE address SET isDefault='1' WHERE id=? AND customer_id=?";
            prst = conn.prepareStatement(sql);
            prst.setInt(1, addressId);
            prst.setInt(2, customerId);
            
            prst.executeUpdate();
            System.out.println("设置默认地址成功");
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    // 辅助方法：将ResultSet映射到Address对象
    private Address mapResultSetToAddress(ResultSet rs) throws SQLException {
        Address address = new Address();
        address.setId(rs.getInt("id"));
        address.setProvince_id(rs.getInt("province_id"));
        address.setCity_id(rs.getInt("city_id"));
        address.setRegion_id(rs.getInt("region_id"));
        address.setDetail(rs.getString("detail"));
        address.setTown_id(rs.getInt("town_id"));
        address.setStreet_id(rs.getInt("street_id"));
        address.setPostcode(rs.getString("postcode"));
        address.setCustomer_id(rs.getInt("customer_id"));
        address.setIsDefault(rs.getString("isDefault"));
        return address;
    }
    
    // 辅助方法：重置用户的默认地址
    private void resetDefaultAddress(Connection conn, int customerId) throws SQLException {
        String resetSql = "UPDATE address SET isDefault='0' WHERE customer_id=?";
        PreparedStatement resetPrst = conn.prepareStatement(resetSql);
        resetPrst.setInt(1, customerId);
        resetPrst.executeUpdate();
        resetPrst.close();
    }
} 