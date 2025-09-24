package com.planr.service;

import java.util.ArrayList;

import com.planr.model.RegisteredUser;


public interface IUserService {

	//Create User
	public void createUser(RegisteredUser registeredUser);
	
	//Update User
	public void updateUser(int loggedInUserUserID, RegisteredUser loggedInUser);
	
	//Delete User
	public boolean deleteUser(int registeredUserIDForDeleteAcc,String passwordForDeleteAcc);
	
	//Read Users
	public ArrayList<RegisteredUser> getRegisteredUsers();
	
	//deleteUserById
	public boolean deleteUserById(int userId); 
	
}
