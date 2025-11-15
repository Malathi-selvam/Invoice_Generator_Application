package com.example.InvoiceGenerator.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Document(collection = "invoices")
public class Invoice {

    @Id
    private String id;

    private LocalDate invoiceDate;
    
    private String companyName;
    private String companyAddress;
    private String companyPhone;
    private String companyEmail;

    private String customerName;
    private String customerAddress;
    private String customerPhone;
    private String customerEmail;

    private List<Item> items = new ArrayList<>();

    public Invoice() {}

    public String getId() { return id; }
    public void setId(String id) { this.id = id; }

    public LocalDate getInvoiceDate() { return invoiceDate; }
    public void setInvoiceDate(LocalDate invoiceDate) { this.invoiceDate = invoiceDate; }

    public String getCompanyName() { return companyName; }
    public void setCompanyName(String companyName) { this.companyName = companyName; }

    public String getCompanyAddress() { return companyAddress; }
    public void setCompanyAddress(String companyAddress) { this.companyAddress = companyAddress; }

    public String getCompanyPhone() { return companyPhone; }
    public void setCompanyPhone(String companyPhone) { this.companyPhone = companyPhone; }

    public String getCompanyEmail() { return companyEmail; }
    public void setCompanyEmail(String companyEmail) { this.companyEmail = companyEmail; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getCustomerAddress() { return customerAddress; }
    public void setCustomerAddress(String customerAddress) { this.customerAddress = customerAddress; }

    public String getCustomerPhone() { return customerPhone; }
    public void setCustomerPhone(String customerPhone) { this.customerPhone = customerPhone; }

    public String getCustomerEmail() { return customerEmail; }
    public void setCustomerEmail(String customerEmail) { this.customerEmail = customerEmail; }

    public List<Item> getItems() { return items; }
    public void setItems(List<Item> items) {
        this.items = (items == null ? new ArrayList<>() : items);
    }

    // Subtotal without tax
    public double getSubtotal() {
        return items.stream()
                .mapToDouble(i -> i.getRate() * i.getQuantity())
                .sum();
    }

    // Total tax
    public double getTotalTax() {
        return items.stream()
                .mapToDouble(i -> i.getRate() * i.getQuantity() * i.getTax() / 100)
                .sum();
    }

    // Grand total
    public double getGrandTotal() {
        return getSubtotal() + getTotalTax();
    }
}
