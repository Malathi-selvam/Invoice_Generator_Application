package com.example.InvoiceGenerator.service;

import com.example.InvoiceGenerator.model.Invoice;
import com.example.InvoiceGenerator.repository.InvoiceRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class InvoiceService {

    private final InvoiceRepository repository;

    public InvoiceService(InvoiceRepository repository) {
        this.repository = repository;
    }

    public List<Invoice> getAll() {
        return repository.findAll();
    }

    public Optional<Invoice> getById(String id) {
        return repository.findById(id);
    }

    public Invoice save(Invoice invoice) {
        return repository.save(invoice);
    }

    public void delete(String id) {
        repository.deleteById(id);
    }
}

