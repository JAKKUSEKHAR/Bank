package com.pentagon.model;

import java.sql.Timestamp;

public class Transaction {
    private int txnId;
    private String type;
    private double amount;
    private int accnum;
    private Timestamp date;

    public int getTxnId() { return txnId; }
    public void setTxnId(int txnId) { this.txnId = txnId; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public double getAmount() { return amount; }
    public void setAmount(double amount) { this.amount = amount; }

    public int getAccnum() { return accnum; }
    public void setAccnum(int accnum) { this.accnum = accnum; }

    public Timestamp getDate() { return date; }
    public void setDate(Timestamp date) { this.date = date; }
}
