package com.artisan.model;

public class Product {
    // 1. Variables (භාණ්ඩයේ විස්තර ගබඩා කිරීමට)
    private int id;
    private String title;
    private double price;
    private String description;
    private int artisanId; // භාණ්ඩය අයිති ශිල්පියාගේ ID එක හඳුනා ගැනීමට

    // 2. Default Constructor (හිස් Constructor එකක්)
    public Product() {
    }

    // 3. Parameterized Constructor (දත්ත සහිතව Object එකක් සෑදීමට)
    public Product(int id, String title, double price, String description, int artisanId) {
        this.id = id;
        this.title = title;
        this.price = price;
        this.description = description;
        this.artisanId = artisanId;
    }

    // 4. Getters and Setters (දත්ත ලබා ගැනීමට සහ වෙනස් කිරීමට)
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    // "description" (විස්තරය) සඳහා වන Getters සහ Setters [cite: 52, 55, 62]
    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public int getArtisanId() {
        return artisanId;
    }

    public void setArtisanId(int artisanId) {
        this.artisanId = artisanId;
    }
}