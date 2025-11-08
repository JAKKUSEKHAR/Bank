package com.pentagon.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/TransferServlet")
public class TransferServlet extends HttpServlet{
  /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

  public void doPost(HttpServletRequest request,HttpServletResponse response)
  {
	  int receiverID=Integer.parseInt(request.getParameter("receiver"));
	  double amount=Double.parseDouble(request.getParameter("amount"));
	  HttpSession session=request.getSession();
	  try {
		int id=DBLogic.transferAmount(receiverID, amount);
		if(id>0)
		{
			String type="Money deposit into Account Number '"+id+"' is ";
			session.setAttribute("type", type);
			session.setAttribute("money", amount);
			double balance=DBLogic.newBalance(AccountUser.getId());
			session.setAttribute("balance",balance);
			response.sendRedirect("success.jsp");
		}
		else
		{
			switch((int)id)
			{
			case -1:
				String type2="Transfer";
				String reason2="Account not found";
				session.setAttribute("reason",reason2);
				session.setAttribute("type", type2);
			   response.sendRedirect("failure.jsp");
			   break;
				
			case -2:
				String type1="Transfer";
			String reason1="Failed to deduct the money";
			session.setAttribute("reason",reason1);
			session.setAttribute("type", type1);
				response.sendRedirect("failure.jsp?reason="+reason1+"&type="+type1);
				break;
			case -3:
				String type3="Transfer";
			String reason3="Insufficient Balance In Your Account";
			session.setAttribute("reason",reason3);
			session.setAttribute("type", type3);
				response.sendRedirect("failure.jsp?reason="+reason3+"&type="+type3);
				break;
				
			}
		}
	} catch (SQLException | IOException | ClassNotFoundException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
  }
}
