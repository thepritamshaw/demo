package com.example.demo.model;

public class Book {

    private String name;
    private double mrp;
    private int discount;
    private String image;
    private double rating;

    public Book(String name, double mrp, int discount, String image, double rating) {
        this.name = name;
        this.mrp = mrp;
        this.discount = discount;
        this.image = image;
        this.rating = rating;
    }

    public String getName() {
        return name;
    }

    public double getMrp() {
        return mrp;
    }

    public double getPrice() {
        return mrp - (mrp * discount / 100.0);
    }

    public int getDiscount() {
        return discount;
    }

    public String getImage() {
        return image;
    }

    public double getRating() {
        return rating;
    }
}