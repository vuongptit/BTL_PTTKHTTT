    /*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.model;
import java.sql.Date;
import java.sql.Time;
import java.util.List;

public class Bill {
    private int id;
    private float totalbill;
    private Time time;
    private Date date;
    private Customer customer;
    private List<OrderedDish> orderedDishes;

    public Bill(int id, float totalbill, Time time, Date date, Customer customer, List<OrderedDish> orderedDishes) {
        this.id = id;
        this.totalbill = totalbill;
        this.time = time;
        this.date = date;
        this.customer = customer;
        this.orderedDishes = orderedDishes;
    }

    public Bill() {
        
    }


    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public float getTotalbill() {
        return totalbill;
    }

    public void setTotalbill(float totalbill) {
        this.totalbill = totalbill;
    }

    public Time getTime() {
        return time;
    }

    public void setTime(Time time) {
        this.time = time;
    }

    public Date getDate() {
        return date;
    }

    public void setDate(Date date) {
        this.date = date;
    }

    public Customer getCustomer() {
        return customer;
    }

    public void setCustomer(Customer customer) {
        this.customer = customer;
    }

    public List<OrderedDish> getOrderedDishes() {
        return orderedDishes;
    }

    public void setOrderedDishes(List<OrderedDish> orderedDishes) {
        this.orderedDishes = orderedDishes;
    }
    
}
