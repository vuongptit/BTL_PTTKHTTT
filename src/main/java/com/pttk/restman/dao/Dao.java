/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.dao;

import java.sql.*;

public class Dao {
    protected Connection getConnection() {
        Connection connection = null;
        String JDBC_URL = "jdbc:mysql://127.0.0.1:3306/db_restman";
        String JDBC_USERNAME = "root";
        String JDBC_PASSWORD = "072004"; 
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD);
            if (connection != null) {
                System.out.println("✅ KẾT NỐI CSDL THÀNH CÔNG!");
            }
        } catch (ClassNotFoundException | SQLException e) {
            System.err.println("❌ LỖI KẾT NỐI CSDL: " + e.getMessage());
            e.printStackTrace();
        }
        return connection;
    }
}
