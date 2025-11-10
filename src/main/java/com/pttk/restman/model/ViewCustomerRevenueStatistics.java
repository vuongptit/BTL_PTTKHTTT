/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pttk.restman.model;

/**
 *
 * @author OS
 */
public class ViewCustomerRevenueStatistics {
    private int customerId;
    private String customerName;
    private float totalBill;

    public ViewCustomerRevenueStatistics(int customerId, String customerName, float totalBill) {
        this.customerId = customerId;
        this.customerName = customerName;
        this.totalBill = totalBill;
    }

    public ViewCustomerRevenueStatistics() {
        
    }

    public int getCustomerId() {
        return customerId;
    }

    public void setCustomerId(int customerId) {
        this.customerId = customerId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public float getTotalBill() {
        return totalBill;
    }

    public void setTotalBill(float totalBill) {
        this.totalBill = totalBill;
    }
    
}
