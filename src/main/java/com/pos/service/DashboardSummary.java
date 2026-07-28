package com.pos.service;

import java.util.ArrayList;
import java.util.List;

public class DashboardSummary {
    private int totalOrders;
    private double totalRevenue;
    private int todayOrders;
    private double todayRevenue;
    private final List<String> topItems = new ArrayList<>();

    public int getTotalOrders() { return totalOrders; }
    public void setTotalOrders(int totalOrders) { this.totalOrders = totalOrders; }

    public double getTotalRevenue() { return totalRevenue; }
    public void setTotalRevenue(double totalRevenue) { this.totalRevenue = totalRevenue; }

    public int getTodayOrders() { return todayOrders; }
    public void setTodayOrders(int todayOrders) { this.todayOrders = todayOrders; }

    public double getTodayRevenue() { return todayRevenue; }
    public void setTodayRevenue(double todayRevenue) { this.todayRevenue = todayRevenue; }

    public List<String> getTopItems() { return topItems; }
}
