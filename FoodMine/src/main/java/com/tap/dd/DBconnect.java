package com.tap.dd;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnect {
	
	 static Connection con;

	public static Connection dbCon() {
		String url = "jdbc:mysql://localhost:3306/food";
		String user = "root";
		String pwd = "root";
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(url,user,pwd);
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return con;
		
	}
}

