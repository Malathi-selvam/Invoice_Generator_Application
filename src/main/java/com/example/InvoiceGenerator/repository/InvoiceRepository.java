package com.example.InvoiceGenerator.repository;

import com.example.InvoiceGenerator.model.Invoice;
import org.springframework.data.mongodb.repository.MongoRepository;

public interface InvoiceRepository extends MongoRepository<Invoice, String> {
}


