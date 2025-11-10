/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.dao;

import com.pttk.restman.model.Dish;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

// BƯỚC 1: Kế thừa từ lớp cha Dao
public class DishDao extends Dao {

    public List<Dish> getListOfDishByKeyword(String keyword) {
        List<Dish> list = new ArrayList<>();
        String sql = "SELECT * FROM tblDish WHERE dishname LIKE ?";

        // BƯỚC 2: Sử dụng phương thức getConnection() được kế thừa
        // try-with-resources sẽ tự động đóng kết nối sau khi dùng xong
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Dish dish = new Dish();
                dish.setId(rs.getInt("id"));
                dish.setDishname(rs.getString("dishname"));
                dish.setDishprice(rs.getFloat("dishprice"));
                dish.setDescription(rs.getString("discription"));
                list.add(dish);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Dish getDishById(int id) {
        Dish dish = null;
        String sql = "SELECT * FROM tblDish WHERE id = ?";
        
        // Tương tự, gọi getConnection() cho mỗi lần truy vấn
        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                dish = new Dish();
                dish.setId(rs.getInt("id"));
                dish.setDishname(rs.getString("dishname"));
                dish.setDishprice(rs.getFloat("dishprice"));
                dish.setDescription(rs.getString("discription"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return dish;
    }
}