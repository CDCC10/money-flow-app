package com.cdcc.server.controller;

import com.cdcc.server.model.Transaction;
import com.cdcc.server.service.ITransactionService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/transactions")
public class TransactionController {
    private final ITransactionService transactionService;
    public TransactionController(ITransactionService transactionService) {
        this.transactionService = transactionService;
    }

    @GetMapping("/{id}")
    public ResponseEntity<Transaction> getTransaction(@PathVariable int id) {
        Transaction transaction = transactionService.findById(id);
        return ResponseEntity.ok(transaction);
    }

    @GetMapping
    public List<Transaction> getTransactions() {
        return transactionService.findAll();
    }

    @PostMapping
    public ResponseEntity<Transaction> addTransaction(@RequestBody Transaction transaction) {
        Transaction newTransaction = transactionService.save(transaction);
        return new ResponseEntity<>(newTransaction, HttpStatus.CREATED);
    }

    @DeleteMapping
    public ResponseEntity<Transaction> deleteTransaction(@RequestBody Transaction transaction) {
        Transaction transactionToDelete = transactionService.findById(transaction.getId());
        return new ResponseEntity<>(transactionToDelete, HttpStatus.OK);
    }
}
