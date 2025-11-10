/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.controller;
import com.pttk.restman.dao.DishDao;
import com.pttk.restman.model.Dish;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/searchDish")
public class DishServlet extends HttpServlet {
    private DishDao dishDao = new DishDao();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<Dish> listDishes = dishDao.getListOfDishByKeyword(keyword);
        req.setAttribute("listDishes", listDishes);
        req.setAttribute("keyword", keyword);
        req.getRequestDispatcher("/customer/SearchForFoodInformationView.jsp").forward(req, resp);
    }
}