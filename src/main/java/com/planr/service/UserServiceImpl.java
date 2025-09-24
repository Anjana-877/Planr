package com.planr.service;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;


import com.planr.model.RegisteredUser;
import com.planr.util.CommonConstants;
import com.planr.util.dbConnection;


public class UserServiceImpl implements IUserService{
	
	private static Connection connection;
	private PreparedStatement preparedStatement;
	
	//Create User
	public void createUser(RegisteredUser registeredUser) {
		try {
			
			connection = dbConnection.getConnection(); // Use dbConnection to get the connection
			
			String sql = "INSERT INTO registered_user(firstname, lastname, address, phone, city, occupation, email, password) "
		            + "VALUES(?, ?, ?, ?, ?, ?, ?, ?)";
			
			// Prepare statement with RETURN_GENERATED_KEYS - For UserId
		    preparedStatement = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
			
			
			preparedStatement.setString(CommonConstants.COLUMN_INDEX_ONE, registeredUser.getFirstname());
			preparedStatement.setString(CommonConstants.COLUMN_INDEX_TWO, registeredUser.getLastname());
			preparedStatement.setString(CommonConstants.COLUMN_INDEX_THREE, registeredUser.getAddress());
	        preparedStatement.setString(CommonConstants.COLUMN_INDEX_FOUR, registeredUser.getPhone());
	        preparedStatement.setString(CommonConstants.COLUMN_INDEX_FIVE, registeredUser.getCity());
	        preparedStatement.setString(CommonConstants.COLUMN_INDEX_SIX, registeredUser.getOccupation());
	        preparedStatement.setString(CommonConstants.COLUMN_INDEX_SEVEN, registeredUser.getEmail());
	        preparedStatement.setString(CommonConstants.COLUMN_INDEX_EIGHT, registeredUser.getPassword());

	        
	        //Get the id when user Sign Up in the SQL table at the same time
	        int affectedRows = preparedStatement.executeUpdate();
	        
	        if (affectedRows > 0) {
	            try (ResultSet generatedKeys = preparedStatement.getGeneratedKeys()) {
	                if (generatedKeys.next()) {
	                    int generatedId = generatedKeys.getInt(1); // Get the auto-incremented ID
	                    registeredUser.setUserId(generatedId); // Set the ID to the RegisteredUser object
	                    
	                    //System.out.println("User ID after signup: " + generatedId); // Debugging output
	                }
	            }
	        }
			
		} catch (Exception e ) {
			e.printStackTrace();
			
		} finally {
			try {
				if (preparedStatement != null) preparedStatement.close();
				if (connection != null) connection.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
	}
	
	
	
	//Update User 
	public void updateUser(int loggedInUserUserID, RegisteredUser loggedInUser) {

		//Check if user id is passed
		if (loggedInUserUserID > 0) {
			
			 //System.out.println("Entered the if block.");

			try {
			
				connection = dbConnection.getConnection(); // Use dbConnection to get the connection
				
				Statement stmt = connection.createStatement();
				ResultSet rs = stmt.executeQuery("SELECT 1");
				if (rs.next()) {
				    //System.out.println("Connection to database successful");
				}
				
				String sql = "UPDATE registered_user AS r SET " +
                        "r.firstname = ?, " +
                        "r.lastname = ?, " +
                        "r.address = ?, " +
                        "r.phone = ?, " +
                        "r.city = ?, " +
                        "r.occupation = ?, " +
                        "r.email = ? ";

		           // Only set the password if a new one is provided
		           if (loggedInUser.getPassword() != null && !loggedInUser.getPassword().isEmpty()) {
		               sql += ", r.password = ? "; // Add password to the SQL statement
		           }
		
		         sql += "WHERE r.id = ?"; // Always include the WHERE clause
		           
		        preparedStatement = connection.prepareStatement(sql);
		        
				
				preparedStatement.setString(CommonConstants.COLUMN_INDEX_ONE, loggedInUser.getFirstname());
				preparedStatement.setString(CommonConstants.COLUMN_INDEX_TWO, loggedInUser.getLastname());
				preparedStatement.setString(CommonConstants.COLUMN_INDEX_THREE, loggedInUser.getAddress());
		        preparedStatement.setString(CommonConstants.COLUMN_INDEX_FOUR, loggedInUser.getPhone());
		        preparedStatement.setString(CommonConstants.COLUMN_INDEX_FIVE, loggedInUser.getCity());
		        preparedStatement.setString(CommonConstants.COLUMN_INDEX_SIX, loggedInUser.getOccupation());
		        preparedStatement.setString(CommonConstants.COLUMN_INDEX_SEVEN, loggedInUser.getEmail());
		        
		        
		        // Set password if it exists
		        int NEW_COLUMN_VALUE = 8;  // Start setting parameters from index 8	     	        
		        if(loggedInUser.getPassword() != null && !loggedInUser.getPassword().isEmpty()) {
		        	preparedStatement.setString(NEW_COLUMN_VALUE , loggedInUser.getPassword());
		        	NEW_COLUMN_VALUE ++;
		        	
		        }
	        	
		      //Assign RegisteredUserID that comes from update form ( Settings.jsp )
		        preparedStatement.setInt(NEW_COLUMN_VALUE, loggedInUser.getUserId());

				preparedStatement.executeUpdate();
				
				
				
				//DEBUG
				int rowsUpdated = preparedStatement.executeUpdate();
				//DEBUG:
				//System.out.println("Rows updated: " + rowsUpdated);
				
				if (rowsUpdated == 0) {
				    System.out.println("No rows were updated. Check if the user ID exists.");
				}
				
			} catch (Exception e ) {
				e.printStackTrace();
				
			} finally {
				try {
					if (preparedStatement != null) preparedStatement.close();
					if (connection != null) connection.close();
				} catch (Exception e) {
					e.printStackTrace();
				}
			}
			
		}
		
	}
	

	//Delete User
	public boolean deleteUser(int registeredUserIDForDeleteAcc,String passwordForDeleteAcc) {
		
		//Check if user id and passwords are passed
		if(registeredUserIDForDeleteAcc > 0 && passwordForDeleteAcc != null && !passwordForDeleteAcc.isEmpty()) {
			
			String enterdPassword = passwordForDeleteAcc;
		
			
			try {
				
				connection = dbConnection.getConnection(); // Use dbConnection to get the connection
				
				// Query to check the user's password
				String sqlForGetOriginalPassword = "SELECT password FROM registered_user WHERE id = ?";
				
				preparedStatement = connection.prepareStatement(sqlForGetOriginalPassword);
				preparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, registeredUserIDForDeleteAcc);
				
				
				ResultSet rs = preparedStatement.executeQuery();
				
				if(rs.next()) {
					
					String storedPassword = rs.getString("password"); //Password field of SQL table
					
					if(storedPassword.equals(enterdPassword)) {
						
									
						String sql = "DELETE FROM registered_user WHERE id = ?";
						
						preparedStatement = connection.prepareStatement(sql);
						preparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, registeredUserIDForDeleteAcc);
					
						
						int rowsDeleted = preparedStatement.executeUpdate();
						
						 
				 				
						//Debug
						if (rowsDeleted > 0) {
							
							//DEBUG:
	                        //System.out.println("User account deleted successfully!");	                        
	                       
	                        return true;
					        
	                    }
					}
					
				}
				
			} catch ( Exception e) {
				e.printStackTrace();
			}
		}
		
		return false;
	}
	
	
	//Read Users
	public ArrayList<RegisteredUser> getRegisteredUsers(){
		
		ArrayList<RegisteredUser> registeredUserList = new ArrayList<RegisteredUser>();
		
		try {
		
			connection = dbConnection.getConnection(); // Use dbConnection to get the connection
			
			// Query to check the user's password
			String sql = "SELECT * FROM registered_user";
			preparedStatement = connection.prepareStatement(sql);
			
			ResultSet rs = preparedStatement.executeQuery();
				
				while(rs.next()) {
					
					RegisteredUser registeredUser = new RegisteredUser();
					
					registeredUser.setUserId(rs.getInt(CommonConstants.COLUMN_INDEX_ONE));
					registeredUser.setFirstname(rs.getString(CommonConstants.COLUMN_INDEX_TWO));
					registeredUser.setLastname(rs.getString(CommonConstants.COLUMN_INDEX_THREE));
					registeredUser.setAddress(rs.getString(CommonConstants.COLUMN_INDEX_FOUR));
					registeredUser.setPhone(rs.getString(CommonConstants.COLUMN_INDEX_FIVE));
					registeredUser.setCity(rs.getString(CommonConstants.COLUMN_INDEX_SIX));
					registeredUser.setOccupation(rs.getString(CommonConstants.COLUMN_INDEX_SEVEN));
					registeredUser.setEmail(rs.getString(CommonConstants.COLUMN_INDEX_EIGHT));
					registeredUser.setPassword(rs.getString(CommonConstants.COLUMN_INDEX_NINE));
					
					registeredUserList.add(registeredUser); //Add to ArrayList
					
				}		
			
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			try {
				if (preparedStatement != null) preparedStatement.close();
				if (connection != null) connection.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
		
		
		return registeredUserList;
	}
	
	//DeleteUserById
	public boolean deleteUserById(int userId) {
		boolean isDeleted = false;
        Connection connection = null;
        PreparedStatement preparedStatement = null;
        
        try {
        	
        	connection = dbConnection.getConnection(); // Use dbConnection to get the connection
			
            String sql = "DELETE FROM registered_user WHERE id = ?";
            
            preparedStatement = connection.prepareStatement(sql);
            preparedStatement.setInt(CommonConstants.COLUMN_INDEX_ONE, userId);
            
            int rowsAffected = preparedStatement.executeUpdate();
            
            if (rowsAffected > 0) {
                isDeleted = true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
			try {
				if (preparedStatement != null) preparedStatement.close();
				if (connection != null) connection.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
		}
        
        return isDeleted;
    }
	

}
