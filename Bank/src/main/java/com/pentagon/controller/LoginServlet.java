package com.pentagon.controller;
import java.io.IOException;
import java.sql.SQLException;

import com.pentagon.model.AccountUser;
import com.pentagon.model.DBLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class LoginServlet extends HttpServlet{
   /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

   public void doPost(HttpServletRequest req,HttpServletResponse resp) throws ServletException, IOException
   {
	    String email=req.getParameter("email");
	    String pass=req.getParameter("password");
	   AccountUser acc;
	try {
		acc = DBLogic.login(email, pass);
		if(acc!=null)
		{	
	   	System.out.println("credintials are matched");
	   	
	   	HttpSession s= req.getSession();
	   	s.setAttribute("id", AccountUser.getId());
	   	s.setAttribute("email", AccountUser.getEmail());
	   	s.setAttribute("pass", AccountUser.getPass());
	   	s.setAttribute("name", AccountUser.getName());
	   	s.setAttribute("phone", AccountUser.getPhone());
	   	s.setAttribute("balance",AccountUser.getBalance());
	     resp.sendRedirect("dashboard.jsp");
	    }
		else
		{
			resp.sendRedirect("login.jsp");
		}

   } catch (ClassNotFoundException | SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
}
}
