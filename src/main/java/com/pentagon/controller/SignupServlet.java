package com.pentagon.controller;
import java.io.IOException;
import java.sql.SQLException;

import com.pentagon.model.DBLogic;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet{
	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	public void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name=req.getParameter("username");
		String email=req.getParameter("email");
		long phone=Long.parseLong(req.getParameter("phone"));
		String pass=req.getParameter("password");
		  if(name!=null)
		  {
		try {
			boolean result=DBLogic.createAccount(name,email,phone,pass);
			if(result==true)
			{
				HttpSession session=req.getSession();
				session.setAttribute("name",name);
				resp.sendRedirect("login.jsp");
			}
			else if(result==false)
			{
				resp.sendRedirect("index.html");
			}
			{
				
			}
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
		  }
		
		
//		PrintWriter p=resp.getWriter();
//		p.println(name + " "+ email+" "+ phone+" "+pass+" ");      // this to print the values directly inside the server in the server 
//		AccountUser.setName(name);
//		AccountUser.setEmail(email);
//		AccountUser.setPhone(phone);
//		AccountUser.setPass(pass);
		
//		System.out.println(AccountUser.getEmail());
//		System.out.println(AccountUser.getPass());
//		req.setAttribute("name", name);
//		RequestDispatcher rd=req.getRequestDispatcher("login.jsp");
//		rd.forward(req, resp);
	}

}
