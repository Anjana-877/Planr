package com.planr.model;

public class Admin extends User{
	
	private int adminId;

	private String position;
	
	private String branchName;
	
	private String adminType;
	
	
	public Admin() {
		super();	
	}

	public Admin(String firstname, String lastname, String phone, String email, String password,
			String confirmPassword,String position, String branchName, String adminType) {
		
		super(firstname,lastname,phone,email,password,confirmPassword);
		this.position = position;
		this.branchName = branchName;
		this.adminType = adminType;
	}
	
	public int getAdminId() {
		return adminId;
	}

	public void setAdminId(int adminId) {
		this.adminId = adminId;
	}
	
	public String getPosition() {
		return position;
	}

	public void setPosition(String position) {
		this.position = position;
	}

	public String getBranchName() {
		return branchName;
	}

	public void setBranchName(String branchName) {
		this.branchName = branchName;
	}

	public String getAdminType() {
		return adminType;
	}

	public void setAdminType(String adminType) {
		this.adminType = adminType;
	}

}
