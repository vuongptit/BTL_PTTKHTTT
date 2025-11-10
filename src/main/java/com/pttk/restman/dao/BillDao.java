/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.dao;

import com.pttk.restman.model.Bill;
import com.pttk.restman.model.Customer;
import com.pttk.restman.model.Dish;
import com.pttk.restman.model.OrderedDish;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BillDao extends Dao {

  
    public List<Bill> getOrderList(int customerId) {
        List<Bill> orderList = new ArrayList<>();
        String sql = "SELECT b.id, b.totalbill, b.time, b.date, m.name as customerName " +
                     "FROM tblBill b " +
                     "JOIN tblCustomer c ON b.tblCustomerId = c.id " +
                     "JOIN tblMember m ON c.id = m.id " +
                     "WHERE b.tblCustomerId = ? " +
                     "ORDER BY b.date DESC, b.time DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, customerId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Bill bill = new Bill();
                bill.setId(rs.getInt("id"));
                bill.setTotalbill(rs.getFloat("totalbill"));
                bill.setTime(rs.getTime("time"));
                bill.setDate(rs.getDate("date"));

                Customer customer = new Customer();
                customer.setId(customerId);
                customer.setName(rs.getString("customerName"));
                
                bill.setCustomer(customer);
                orderList.add(bill);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orderList;
    }

    /*
     * Lấy thông tin chi tiết của một hóa đơn, bao gồm cả danh sách các món ăn đã gọi.
     * @param billId ID của hóa đơn cần xem chi tiết.
     * @return một đối tượng Bill đầy đủ thông tin, hoặc null nếu không tìm thấy.
     */
    public Bill getOrderDetail(int billId) {
        Bill bill = null;
        List<OrderedDish> orderedDishes = new ArrayList<>();
        String sql = "SELECT b.id as billId, b.totalbill, b.time, b.date, " +
                     "m.id as customerId, m.name as customerName, " +
                     "od.quantity, od.price, " +
                     "d.id as dishId, d.dishname, d.discription " +
                     "FROM tblBill b " +
                     "JOIN tblCustomer c ON b.tblCustomerId = c.id " +
                     "JOIN tblMember m ON c.id = m.id " +
                     "JOIN tblOrderedDish od ON od.tblBillId = b.id " +
                     "JOIN tblDish d ON od.tblDishId = d.id " +
                     "WHERE b.id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, billId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                // Thông tin về Bill và Customer chỉ cần khởi tạo một lần
                if (bill == null) {
                    bill = new Bill();
                    bill.setId(rs.getInt("billId"));
                    bill.setTotalbill(rs.getFloat("totalbill"));
                    bill.setTime(rs.getTime("time"));
                    bill.setDate(rs.getDate("date"));

                    Customer customer = new Customer();
                    customer.setId(rs.getInt("customerId"));
                    customer.setName(rs.getString("customerName"));
                    
                    bill.setCustomer(customer);
                }

                // Tạo đối tượng Dish
                Dish dish = new Dish();
                dish.setId(rs.getInt("dishId"));
                dish.setDishname(rs.getString("dishname"));
                dish.setDescription(rs.getString("discription"));
                // dish.setDishprice(...) // Có thể lấy giá hiện tại nếu cần

                // Tạo đối tượng OrderedDish cho mỗi món trong hóa đơn
                OrderedDish orderedDish = new OrderedDish();
                orderedDish.setQuantity(rs.getInt("quantity"));
                orderedDish.setPrice(rs.getFloat("price")); // Giá tại thời điểm mua
                orderedDish.setDish(dish);
                
                orderedDishes.add(orderedDish);
            }
            
            // Sau khi vòng lặp kết thúc, gán danh sách món ăn vào hóa đơn
            if (bill != null) {
                bill.setOrderedDishes(orderedDishes);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bill;
    }
}
