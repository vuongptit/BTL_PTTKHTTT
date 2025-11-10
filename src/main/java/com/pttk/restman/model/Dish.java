/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.model;

/**
 *
 * @author OS
 */
public class Dish {
    private int id;
    private String dishname;
    private float dishprice;
    private String description;

    public Dish(int id, String dishname, float dishprice, String description) {
        this.id = id;
        this.dishname = dishname;
        this.dishprice = dishprice;
        this.description = description;
    }

    public Dish() {}

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getDishname() {
        return dishname;
    }

    public void setDishname(String dishname) {
        this.dishname = dishname;
    }

    public float getDishprice() {
        return dishprice;
    }

    public void setDishprice(float dishprice) {
        this.dishprice = dishprice;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
    
}
