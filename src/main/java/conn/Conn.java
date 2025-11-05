package conn;
import java.sql.*;
import java.sql.Connection;
import java.sql.DriverManager;

public class Conn {
	public static Connection getConn(){
		Connection con;
		String url = "jdbc:mysql://localhost:3306/";
		String username = "root";
		String password = "Davinder27@";
		String database = "adj";
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(url+database,username,password);
			System.out.println("Connection Created");
			return con;
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}
}

