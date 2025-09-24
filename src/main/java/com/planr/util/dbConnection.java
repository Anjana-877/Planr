package com.planr.util;

import java.sql.Connection;

import java.sql.DriverManager;

public class dbConnection {

	
	private static String url = "jdbc:mysql://localhost:3306/planr";
	private static String user = "root";
	private static String pass = "12345678";
	private static Connection con;
	
	
	public static Connection getConnection () {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(url, user, pass);
			
		}
		catch(Exception e) {
			
			System.out.println("Database Not Connect !");
			
		}
		return con;
		
	}
	
}
