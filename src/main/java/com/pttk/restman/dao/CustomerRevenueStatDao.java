/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.dao;
import com.pttk.restman.model.ViewCustomerRevenueStatistics;
import java.sql.Date; 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
public class CustomerRevenueStatDao extends Dao {
    public List<ViewCustomerRevenueStatistics> getCustomerRevenueStat(Date startDate, Date endDate) {
        List<ViewCustomerRevenueStatistics> stats = new ArrayList<>();
        String sql = "SELECT c.id, m.name, SUM(b.totalbill) as total FROM tblCustomer c " +
                     "JOIN tblMember m ON c.id = m.id " +
                     "JOIN tblBill b ON b.tblCustomerId = c.id " +
                     "WHERE b.date BETWEEN ? AND ? " +
                     "GROUP BY c.id, m.name ORDER BY total";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, startDate);
            ps.setDate(2, endDate);
            ResultSet rs = ps.executeQuery();
            while(rs.next()){
                ViewCustomerRevenueStatistics stat = new ViewCustomerRevenueStatistics();
                stat.setCustomerId(rs.getInt("id"));
                stat.setCustomerName(rs.getString("name"));
                stat.setTotalBill(rs.getFloat("total"));
                stats.add(stat);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return stats;
    }
}