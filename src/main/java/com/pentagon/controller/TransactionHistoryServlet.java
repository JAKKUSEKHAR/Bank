package com.pentagon.controller;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.pentagon.DBConnection.ProvideConnection;
import com.pentagon.model.Transaction;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/transactionhistoryservlet")
public class TransactionHistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer accnum = (Integer) session.getAttribute("id");  // get user’s account id from session

        if (accnum == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Transaction> transactions = new ArrayList<>();

        try (Connection con = ProvideConnection.giveConnection();
             PreparedStatement ps = con.prepareStatement(
                     "SELECT txn_id, type, amount, accnum, date FROM transaction WHERE accnum = ? ORDER BY date DESC")) {

            ps.setInt(1, accnum);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Transaction txn = new Transaction();
                txn.setTxnId(rs.getInt("txn_id"));
                txn.setType(rs.getString("type"));
                txn.setAmount(rs.getDouble("amount"));
                txn.setAccnum(rs.getInt("accnum"));
                txn.setDate(rs.getTimestamp("date"));
                transactions.add(txn);
            }

            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // store data for JSP
        request.setAttribute("transactions", transactions);
        request.getRequestDispatcher("transactionhistory.jsp").forward(request, response);
    }
}
