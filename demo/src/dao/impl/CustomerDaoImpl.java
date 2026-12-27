package dao.impl;

import dao.ICustomerDao;
import entity.Customer;

import java.sql.*;
import java.util.Date;
import static dao.Db.getConn;

public class CustomerDaoImpl implements ICustomerDao {

    @Override
    public int insert(Customer customer) {
        int i = 0;
        String sql = "INSERT INTO customer (realname, username, pass, imgUrl, intro, tel, email, gender, cardID, regTime, state, level) VALUES (?,?,?,?,?,?,?,?,?,?,?,?)";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            // 获取数据库连接
            conn = getConn();
            System.out.println("数据库连接获取成功");

            // 准备SQL语句
            prst = conn.prepareStatement(sql);
            prst.setString(1, customer.getRealname());
            prst.setString(2, customer.getUsername());
            prst.setString(3, customer.getPass());
            prst.setString(4, customer.getImgUrl());
            prst.setString(5, customer.getIntro());
            prst.setString(6, customer.getTel());
            prst.setString(7, customer.getEmail());
            prst.setString(8, customer.getGender());
            prst.setString(9, customer.getCardID());

            // 设置注册时间
            Date regTime = customer.getRegTime();
            if (regTime != null) {
                prst.setTimestamp(10, new Timestamp(regTime.getTime()));
            } else {
                prst.setTimestamp(10, new Timestamp(System.currentTimeMillis()));
            }

            prst.setInt(11, customer.getState());
            prst.setInt(12, customer.getLevel());

            // 执行SQL语句
            i = prst.executeUpdate();
            System.out.println("SQL执行成功，插入行数: " + i);

        } catch (SQLException throwables) {
            // 打印详细的SQL错误信息
            System.err.println("SQL执行错误: " + throwables.getMessage());
            System.err.println("错误代码: " + throwables.getErrorCode());
            System.err.println("SQL状态: " + throwables.getSQLState());
            throwables.printStackTrace();

        } finally {
            // 确保资源被关闭
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
                System.out.println("数据库资源已关闭");
            } catch (SQLException e) {
                System.err.println("关闭资源时出错: " + e.getMessage());
                e.printStackTrace();
            }
        }

        return i;
    }


    // 新增登录查询方法
    public Customer login(String u, String p) {
        String sql = "select * from customer where username=? and pass=?";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        Customer customer = null;

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setString(1, u);
            prst.setString(2, p);
            rs = prst.executeQuery();

            if (rs.next()) {
                customer = new Customer();
                customer.setId(rs.getInt("id"));
                customer.setRealname(rs.getString("realname"));
                customer.setUsername(rs.getString("username"));
                customer.setPass(rs.getString("pass"));
                customer.setImgUrl(rs.getString("imgUrl"));
                customer.setIntro(rs.getString("intro"));
                customer.setTel(rs.getString("tel"));
                customer.setEmail(rs.getString("email"));
                customer.setGender(rs.getString("gender"));
                customer.setCardID(rs.getString("cardID"));
                customer.setRegTime(rs.getTimestamp("regTime"));
                customer.setState(rs.getInt("state"));
                customer.setLevel(rs.getInt("level"));
            }
        } catch (SQLException throwables) {
            throwables.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return customer;
    }

    //异步校验
    public boolean isExist(String un) {
        boolean f = false;
        String sql = "select username from customer where username=?";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setString(1, un);
            rs = prst.executeQuery();
            // 展开结果集数据库
            if (rs.next()) {
                f = true;
            }
        } catch (SQLException throwables) {
            throwables.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (prst != null) prst.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return f;
    }


    // 新增更新方法
    public void update(Customer customer) {
        String sql = "UPDATE customer SET imgUrl = ? WHERE id = ?";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            // 获取数据库连接
            conn = getConn();
            System.out.println("数据库连接获取成功");

            // 准备 SQL 语句
            prst = conn.prepareStatement(sql);
            prst.setString(1, customer.getImgUrl());
            prst.setInt(2, customer.getId());

            // 执行 SQL 语句
            prst.executeUpdate();
            System.out.println("SQL 执行成功，更新头像字段");

        } catch (SQLException throwables) {
            // 打印详细的 SQL 错误信息
            System.err.println("SQL 执行错误: " + throwables.getMessage());
            System.err.println("错误代码: " + throwables.getErrorCode());
            System.err.println("SQL 状态: " + throwables.getSQLState());
            throwables.printStackTrace();

        } finally {
            // 确保资源被关闭
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
                System.out.println("数据库资源已关闭");
            } catch (SQLException e) {
                System.err.println("关闭资源时出错: " + e.getMessage());
                e.printStackTrace();
            }
        }
    }


    // 新增资料更新方法
    public void updateInfo(Customer customer) {
        String sql = "UPDATE customer SET email = ?, tel = ?, pass = ? WHERE id = ?";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setString(1, customer.getEmail());
            prst.setString(2, customer.getTel());
            prst.setString(3, customer.getPass());
            prst.setInt(4, customer.getId());
            prst.executeUpdate();
            System.out.println("SQL 执行成功，更新用户资料");
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("更新用户资料失败", e);
        } finally {
            // 确保资源被关闭
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
                System.out.println("数据库资源已关闭");
            } catch (SQLException e) {
                System.err.println("关闭资源时出错: " + e.getMessage());
                e.printStackTrace();
            }
        }
    }

    @Override
    public void updateProfile(Customer customer) {
        String sql = "UPDATE customer SET username = ?, pass = ?, tel = ?, email = ?, gender = ? WHERE id = ?";
        Connection conn = null;
        PreparedStatement prst = null;

        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setString(1, customer.getUsername());
            prst.setString(2, customer.getPass());
            prst.setString(3, customer.getTel());
            prst.setString(4, customer.getEmail());
            prst.setString(5, customer.getGender());
            prst.setInt(6, customer.getId());

            prst.executeUpdate();
            System.out.println("SQL 执行成功，更新用户资料");
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("更新用户资料失败", e);
        } finally {
            try {
                if (prst != null) prst.close();
                if (conn != null) conn.close();
                System.out.println("数据库资源已关闭");
            } catch (SQLException e) {
                System.err.println("关闭资源时出错: " + e.getMessage());
                e.printStackTrace();
            }
        }
    }

    @Override
    public boolean isExistTel(String tel) {
        boolean exists = false;
        String sql = "SELECT tel FROM customer WHERE tel = ?";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        
        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setString(1, tel);
            rs = prst.executeQuery();
            
            if (rs.next()) {
                exists = true;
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
        return exists;
    }

    @Override
    public boolean isExistEmail(String email) {
        boolean exists = false;
        String sql = "SELECT email FROM customer WHERE email = ?";
        Connection conn = null;
        PreparedStatement prst = null;
        ResultSet rs = null;
        
        try {
            conn = getConn();
            prst = conn.prepareStatement(sql);
            prst.setString(1, email);
            rs = prst.executeQuery();
            
            if (rs.next()) {
                exists = true;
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
        return exists;
    }
}