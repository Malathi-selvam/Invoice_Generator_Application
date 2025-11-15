package com.example.InvoiceGenerator.controller;

import com.example.InvoiceGenerator.model.Invoice;
import com.example.InvoiceGenerator.model.Item;
import com.example.InvoiceGenerator.service.InvoiceService;
import com.itextpdf.text.Document;
import com.itextpdf.text.Font;
import com.itextpdf.text.FontFactory;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.ArrayList;

@Controller
@RequestMapping("/invoices")
public class InvoiceController {

    private final InvoiceService service;

    public InvoiceController(InvoiceService service) {
        this.service = service;
    }

    // Show all invoices
    @GetMapping("/")
    public String listInvoices(Model model) {
        model.addAttribute("invoices", service.getAll());
        return "index";
    }

    // Show add invoice form
    @GetMapping("/add")
    public String addInvoiceForm(Model model) {
        Invoice invoice = new Invoice();
        invoice.setItems(new ArrayList<>());
        invoice.getItems().add(new Item()); // at least one empty row
        model.addAttribute("invoice", invoice);
        return "add-invoice";
    }

    // Save invoice
    @PostMapping("/save")
    public String saveInvoice(@ModelAttribute Invoice invoice) {

        // Remove empty items (name not filled)
        if (invoice.getItems() != null) {
            invoice.setItems(
                invoice.getItems().stream()
                        .filter(i -> i.getName() != null && !i.getName().isBlank())
                        .toList()
            );
        }

        // Ensure numeric fields are non-null
        for (Item item : invoice.getItems()) {
            if (item.getQuantity() == null) item.setQuantity(0);
            if (item.getRate() == null) item.setRate(0.0);
            if (item.getTax() == null) item.setTax(0.0);
        }

        System.out.println("Saving Invoice with " + invoice.getItems().size() + " items.");
        service.save(invoice);

        return "redirect:/invoices/";
    }

    // View invoice details
    @GetMapping("/view/{id}")
    public String viewInvoice(@PathVariable String id, Model model) {
        Invoice invoice = service.getById(id).orElse(null);
        if (invoice == null) return "redirect:/invoices/";
        model.addAttribute("invoice", invoice);
        return "view-invoices";
    }

    // Delete invoice
    @GetMapping("/delete/{id}")
    public String deleteInvoice(@PathVariable String id) {
        service.delete(id);
        return "redirect:/invoices/";
    }

    // Download PDF (optional)
    @GetMapping("/download/{id}")
    public void downloadInvoicePdf(@PathVariable String id, HttpServletResponse response) throws IOException {
        Invoice invoice = service.getById(id).orElse(null);
        if (invoice == null) return;
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=invoice_" + invoice.getId() + ".pdf");

        Document document = new Document();
        try {
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font titleFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20);
            Paragraph title = new Paragraph("Invoice", titleFont);
            title.setAlignment(Paragraph.ALIGN_CENTER);
            document.add(title);
            document.add(new Paragraph(" "));

            // Company & Customer Info
            PdfPTable infoTable = new PdfPTable(2);
            infoTable.setWidthPercentage(100);

            PdfPCell companyCell = new PdfPCell();
            companyCell.addElement(new Paragraph("Company: " + invoice.getCompanyName()));
            companyCell.addElement(new Paragraph("Address: " + invoice.getCompanyAddress()));
            companyCell.addElement(new Paragraph("Phone: " + invoice.getCompanyPhone()));
            companyCell.addElement(new Paragraph("Email: " + invoice.getCompanyEmail()));
            companyCell.setBorder(PdfPCell.NO_BORDER);

            PdfPCell customerCell = new PdfPCell();
            customerCell.addElement(new Paragraph("Customer: " + invoice.getCustomerName()));
            customerCell.addElement(new Paragraph("Address: " + invoice.getCustomerAddress()));
            customerCell.addElement(new Paragraph("Phone: " + invoice.getCustomerPhone()));
            customerCell.addElement(new Paragraph("Email: " + invoice.getCustomerEmail()));
            customerCell.setBorder(PdfPCell.NO_BORDER);

            infoTable.addCell(companyCell);
            infoTable.addCell(customerCell);
            document.add(infoTable);
            document.add(new Paragraph(" "));

            // Items table
            PdfPTable table = new PdfPTable(5);
            table.setWidthPercentage(100);
            table.setWidths(new int[]{4,2,2,2,2});

            table.addCell("Description");
            table.addCell("Quantity");
            table.addCell("Rate");
            table.addCell("Tax (%)");
            table.addCell("Total");

            if(invoice.getItems() != null){
                for(Item item: invoice.getItems()){
                    int qty = item.getQuantity() != null ? item.getQuantity() : 0;
                    double rate = item.getRate() != null ? item.getRate() : 0.0;
                    double tax = item.getTax() != null ? item.getTax() : 0.0;

                    double total = qty*rate + (qty*rate*tax/100);

                    table.addCell(item.getName());
                    table.addCell(String.valueOf(qty));
                    table.addCell(String.valueOf(rate));
                    table.addCell(String.valueOf(tax));
                    table.addCell(String.format("%.2f", total));
                }
            }

            document.add(table);
            document.add(new Paragraph(" "));

            Paragraph totals = new Paragraph(
                    String.format("Subtotal: ₹%.2f\nTotal Tax: ₹%.2f\nGrand Total: ₹%.2f",
                            invoice.getSubtotal(),
                            invoice.getTotalTax(),
                            invoice.getGrandTotal())
            );
            totals.setAlignment(Paragraph.ALIGN_RIGHT);
            document.add(totals);

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            document.close();
        }
    }
}
