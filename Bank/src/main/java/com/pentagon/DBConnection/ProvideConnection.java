package com.pentagon.DBConnection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ProvideConnection {
public static Connection giveConnection() throws ClassNotFoundException, SQLException
{
	Class.forName("com.mysql.cj.jdbc.Driver");
	String url="jdbc:mysql://localhost:3306/pentagonbank?user=root&password=tiger";
	Connection con=DriverManager.getConnection(url);
	return con;	
}
}
