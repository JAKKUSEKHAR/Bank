package com.pentagon.controller;

import java.io.IOException;
import java.sql.SQLException;
import com.pentagon.model.DBLogic;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
 
	public void doPost(HttpServletRequest request,HttpServletResponse resp) throws IOException
	{
		HttpSession session=request.getSession();
	double amnt=Double.parseDouble(request.getParameter("amount"));
	int id=Integer.parseInt(request.getParameter("accountId"));
	  try {
	 boolean result= DBLogic.deposit(amnt, id);
	 String type="Deposit";
	 String reason="No User Found";
	 if(result==true)
	 {
		 session.setAttribute("money", amnt);
		 session.setAttribute("type", type);
		double balance= DBLogic.newBalance(id);
		session.setAttribute("balance", balance);
		  resp.sendRedirect("success.jsp");
	 }
	 else
	 {
		 session.setAttribute("type",type);
		 session.setAttribute("reason", reason);
		 resp.sendRedirect("failure.jsp");
	 }
	} catch (SQLException | ClassNotFoundException e) {

		e.printStackTrace();
	}
	}
}
