package com.shoolini.librarymanagement.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.shoolini.librarymanagement.model.User;

public class UserDao {

	public int registerUser(User user) throws ClassNotFoundException {
		String INSERT_USERS_SQL = "INSERT INTO user" + "  (firstName, lastName, email, password, contact) VALUES "
				+ " (?, ?, ?, ?,?);";

		int result = 0;

		Class.forName("com.mysql.jdbc.Driver");

		try (Connection connection = DriverManager
				.getConnection("jdbc:mysql://localhost:3306/library_management?useSSL=false", "rudra", "rudra@1430");

				// Step 2:Create a statement using connection object
				PreparedStatement preparedStatement = connection.prepareStatement(INSERT_USERS_SQL)) {
			// preparedStatement.setInt(1, 1);
			preparedStatement.setString(1, user.getFirstName());
			preparedStatement.setString(2, user.getLastName());
			preparedStatement.setString(3, user.getEmail());
			preparedStatement.setString(4, user.getPassword());
			preparedStatement.setString(5, user.getContact());

			System.out.println(preparedStatement);
			// Step 3: Execute the query or update query
			result = preparedStatement.executeUpdate();

		} catch (SQLException e) {
			// process sql exception
			printSQLException(e);
		}
		return result;
	}

	public User loginUser(User usr) throws ClassNotFoundException {
		String query = "select * from  user where email = '" + usr.getEmail() + "';";

		User user = new User();

		Class.forName("com.mysql.cj.jdbc.Driver");

		try (Connection conn = DriverManager
				.getConnection("jdbc:mysql://localhost:3306/library_management?useSSL=false", "rudra", "rudra@1430");
				Statement stmt = conn.createStatement();
				ResultSet rs = stmt.executeQuery(query);) {

			while (rs.next()) {
				// Display values
				System.out.print("firstName: " + rs.getString("firstName"));
				System.out.println("lastName: " + rs.getString("lastName"));
				System.out.print("email: " + rs.getString("email"));
				System.out.println("password: " + rs.getString("password"));
				System.out.print("contact: " + rs.getString("contact"));
				System.out.println("profile: " + rs.getString("profile"));
				// set values to user objet
				user.setFirstName(rs.getString("firstName"));
				user.setLastName(rs.getString("lastName"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setContact(rs.getString("contact"));
				user.setProfile(rs.getString("profile"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

	private void printSQLException(SQLException ex) {
		for (Throwable e : ex) {
			if (e instanceof SQLException) {
				e.printStackTrace(System.err);
				System.err.println("SQLState: " + ((SQLException) e).getSQLState());
				System.err.println("Error Code: " + ((SQLException) e).getErrorCode());
				System.err.println("Message: " + e.getMessage());
				Throwable t = ex.getCause();
				while (t != null) {
					System.out.println("Cause: " + t);
					t = t.getCause();
				}
			}
		}
	}

}
