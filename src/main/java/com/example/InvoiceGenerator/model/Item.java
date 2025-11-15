package com.example.InvoiceGenerator.model;

public class Item {
    private String name;
    private Integer quantity;  // use wrapper type
    private Double rate;       // use wrapper type
    private Double tax;        // use wrapper type

    public Item() {
        this.quantity = 0;
        this.rate = 0.0;
        this.tax = 0.0;
    }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = (quantity == null ? 0 : quantity); }

    public Double getRate() { return rate; }
    public void setRate(Double rate) { this.rate = (rate == null ? 0.0 : rate); }

    public Double getTax() { return tax; }
    public void setTax(Double tax) { this.tax = (tax == null ? 0.0 : tax); }

    public double getTotal() {
        return (rate * quantity) + (rate * quantity * tax / 100);
    }
}


