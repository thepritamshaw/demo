package com.example.demo.model;

public class Book {

    private String name;
    private double price;
    private int discount;
    private String image;

    public Book(String name, double price, int discount, String image) {
        this.name = name;
        this.price = price;
        this.discount = discount;
        this.image = image;
    }

    public String getName() {
        return name;
    }

    public double getPrice() {
        return price;
    }

    public int getDiscount() {
        return discount;
    }

    public String getImage() {
        return image;
    }
}