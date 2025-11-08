package com.pentagon.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;

import com.pentagon.model.*;

@WebServlet("/WithdrawServlet")
public class WithdrawSerlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		   double amount=Double.parseDouble(request.getParameter("amount"));
//		   int pin=Integer.parseInt(request.getParameter("pin"));
		   HttpSession session=request.getSession();
		   try {
			double money=DBLogic.withdraw(amount);
			if(money>0)
			{				
				session.setAttribute("money",money);
//				System.out.println(AccountUser.getId());
				Double newBalance =DBLogic.newBalance(AccountUser.getId());
				session.setAttribute("balance",newBalance);
			response.sendRedirect("success.jsp");
			}
			else
			{
				switch((int)money)
				{
				case -1:
					response.sendRedirect("failure.jsp");
					break;
				case -2:
					String type1="Withdraw";
				String reason1="Insufficient Balance";
				session.setAttribute("type",type1);
				session.setAttribute("reason",reason1);
					response.sendRedirect("failure.jsp");
					break;
				case -3:
					String type2="Login";
					String reason2="Account not found";
					session.setAttribute("type",type2);
					session.setAttribute("reason",reason2);
				   response.sendRedirect("failure.jsp");
				   break;
					
				}
					
				}
				
		} catch (SQLException | ClassNotFoundException e) {

			e.printStackTrace();
		}
	}

}
