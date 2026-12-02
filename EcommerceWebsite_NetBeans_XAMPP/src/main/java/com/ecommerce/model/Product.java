package com.ecommerce.model;

public class Product {
    private int id, stock;
    private String name, description, image, category;
    private double price;

    public Product() {}

    public Product(int id, String name, String description, double price, String image, int stock, String category) {
        this.id=id; this.name=name; this.description=description; this.price=price;
        this.image=image; this.stock=stock; this.category=category;
    }
    public int getId(){return id;}
    public void setId(int v){id=v;}
    public String getName(){return name;}
    public void setName(String v){name=v;}
    public String getDescription(){return description;}
    public void setDescription(String v){description=v;}
    public double getPrice(){return price;}
    public void setPrice(double v){price=v;}
    public String getImage(){return image;}
    public void setImage(String v){image=v;}
    public int getStock(){return stock;}
    public void setStock(int v){stock=v;}
    public String getCategory(){return category;}
    public void setCategory(String v){category=v;}
}
