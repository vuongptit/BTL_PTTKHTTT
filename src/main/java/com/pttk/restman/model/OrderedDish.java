/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.model;

/**
 *
 * @author OS
 */
public class OrderedDish {
    private int quantity;
    private float price;
    private Dish dish;

    public OrderedDish(int quantity, float price, Dish dish) {
        this.quantity = quantity;
        this.price = price;
        this.dish = dish;
    }

    public OrderedDish() {
        
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public float getPrice() {
        return price;
    }

    public void setPrice(float price) {
        this.price = price;
    }

    public Dish getDish() {
        return dish;
    }

    public void setDish(Dish dish) {
        this.dish = dish;
    }
    
}
