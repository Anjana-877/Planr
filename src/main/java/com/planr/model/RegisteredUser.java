package com.planr.model;

public class RegisteredUser extends User{
	
	private int userId;
	
	private String address;
	
	private String city;
	
	private String occupation;
	
	public RegisteredUser() {
		super();
	}

	public RegisteredUser(String firstname, String lastname, String phone, String email, String password,
			String confirmPassword, String address, String city, String occupation) {
		super(firstname, lastname, phone, email, password, confirmPassword);
		this.address = address;
		this.city = city;
		this.occupation = occupation;
	}
	
	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getOccupation() {
		return occupation;
	}

	public void setOccupation(String occupation) {
		this.occupation = occupation;
	}

	public String getCity() {
		return city;
	}

	public void setCity(String location) {
		this.city = location;
	}


	
	

}
