package com.pentagon.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import com.pentagon.DBConnection.ProvideConnection;
public class DBLogic {
	static Connection con;
	static PreparedStatement ps;
//	static int loggedId=0;
public static boolean createAccount(String name, String email, long phone, String pass) throws ClassNotFoundException, SQLException
{	
	con=com.pentagon.DBConnection.ProvideConnection.giveConnection();
	String qry="insert into bankaccount(name,email,phone,password)values(?,?,?,?)";
	ps=con.prepareStatement(qry);
    ps.setString(1,name);
    ps.setString(2,email);
    ps.setLong(3, phone);
    ps.setString(4, pass);
  int rs = ps.executeUpdate();
  if(rs>0)
  {
	 System.out.println("accounted created successfully");
     return true;
  }
  else
  {
	 System.out.println("account not created");
     return false;
  }
}
public static AccountUser login(String email,String pass) throws SQLException, ClassNotFoundException {
	  String qry="select * from bankaccount where email=? and password=?";
	  con=ProvideConnection.giveConnection();
	  ps=con.prepareStatement(qry);
	  ps.setString(1,email);
	  ps.setString(2,pass);
	  
	      ResultSet res=ps.executeQuery();
	      if(res.next())
	      {
	    	  int id=res.getInt(1);
	          String name=res.getString(2);
	          String mail=res.getString(3);
	          long phone=res.getLong(4);
	          String password=res.getString(5);
	          double balance=res.getDouble(6);
//	          double bal=res.getDouble(6);
	          
	        AccountUser acc=new AccountUser();
	        AccountUser.setId(id);
	        AccountUser.setName(name);
	        AccountUser.setEmail(mail);
	        AccountUser.setPass(password);
	        AccountUser.setPhone(phone);
	        AccountUser.setBalance(balance);
	        return acc;
	      }
	      else
	      {
//	        System.out.println("no record found");
//	        System.out.println("loggin failed");
	    	  return  null;
	      }
	}
public static double withdraw(double amnt) throws SQLException {
	   String sqry="select balance from bankaccount where id=?";
	   ps=con.prepareStatement(sqry);
	   ps.setInt(1, AccountUser.getId());
	   ResultSet res1=ps.executeQuery();
	   if(res1.next())
	   {
	   if(amnt<=res1.getDouble("balance"))
	   { 
	   String uqry="update bankaccount set balance=balance-? where id=?";
	   ps=con.prepareStatement(uqry);
	   ps.setDouble(1,amnt);
	   ps.setInt(2,AccountUser.getId());
	   int res= ps.executeUpdate();
	   if(res!=0)
	   {
		   System.out.println("withdrawn successful"+amnt);
		   recordTransactionHistory("wihtdraw",amnt,AccountUser.getId());
		   return amnt;
	   }
	   else
	   {
		   System.out.println("withdraw failed");
	      return -1;
	   }
	   }
	   else
	   {
		   System.out.println("insufficient balance");
		   return -2;
	   }
	   }
	   else
	   {
		   System.out.println("account not found ");
		   return -3;
	   }
	}
public static boolean deposit(double amnt,int id) throws SQLException {

	String dqry="update bankaccount set balance=balance+? where id=?";
	ps=con.prepareStatement(dqry);
	ps.setDouble(1,amnt);
	ps.setInt(2,id);
  int res=ps.executeUpdate();
  if(res!=0)
  {
	  
	  System.out.println("amount deposited successfully");
	  recordTransactionHistory("deposit",amnt,AccountUser.getId());
	  return true;
  }
  else
  {
	  System.out.println("failed to deposit");
	  return false;
  }
}
public static int transferAmount(int id,double amnt) throws SQLException {
	
	String balcheckqry="select balance from bankaccount where id=?";
	ps=con.prepareStatement(balcheckqry);
	ps.setInt(1,AccountUser.getId());
	ResultSet rs=ps.executeQuery();
	if(rs.next())
	{
	if(amnt<=rs.getDouble("balance"))
	{
		con.setAutoCommit(false);
		try
		{	
		String decreasebal="update bankaccount set balance=balance-? where id=?";
		ps=con.prepareStatement(decreasebal);
		ps.setDouble(1,amnt);
		ps.setInt(2,AccountUser.getId());
		int res=ps.executeUpdate();
		if(res!=0)
		{
			System.out.println("amount deducting from the account....."+AccountUser.getId());
			recordTransactionHistory("debited",amnt,AccountUser.getId());
			String updatebal="update bankaccount set balance=balance+? where id=?";
			ps=con.prepareStatement(updatebal);
			ps.setDouble(1,amnt);
			ps.setInt(2, id);
			int res1=ps.executeUpdate();
			if(res1!=0)
			{
				System.out.println("amount added into the bank account ...."+id);
				recordTransactionHistory("credited",amnt,id);
				con.commit();
//				return new AccountUser();
				return id;
			}
			else
			{
				System.out.println("account not found");
				con.rollback();
//				return null;
				return -1;
			}
		}else
		{
			System.out.println("failed to deduct the amount");
//			return null;
			return -2;
		}
		}
		catch(Exception e)
		{
			con.rollback();
		}
	}
	else
	{
		System.out.println("insufficient balance");
//		return null;
		return -3;
	}
	}
//	return null;	
	return -4;
}
public static double newBalance(int id) throws ClassNotFoundException, SQLException
{
	double newBalance=0.0;
	con=ProvideConnection.giveConnection();
	ps=con.prepareStatement("select * from bankaccount where id=?");
	ps.setInt(1, id);
	ResultSet rs=ps.executeQuery();
	if(rs.next())
	{
		 newBalance=rs.getDouble(6);
	}
	return newBalance;
	
}
public static void recordTransactionHistory(String type,double amount,int id) throws SQLException
{
	 String qry="insert into transaction(type,amount,accNum,date)values(?,?,?,?) ";
	 ps=con.prepareStatement(qry);
	 ps.setString(1,type);
	 ps.setDouble(2,amount);
	 ps.setInt(3, id);
	 ps.setTimestamp(4,Timestamp.valueOf(LocalDateTime.now()));
	 ps.executeUpdate();
}
}
