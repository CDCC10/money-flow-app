package com.cdcc.server.service;

import com.cdcc.server.model.Transaction;

import java.util.List;

public interface ITransactionService {
    Transaction findById(int id);
    List<Transaction> findAll();
    Transaction save(Transaction transaction);
    Transaction delete(int id);
}
