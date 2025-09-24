package com.planr.model;

import java.sql.Timestamp;

public class Message {
	
	private int messageId;
    private int userId;
    private int adminId;        // To identify the admin
    private String userMessage; // Message from user
    private String adminMessage; // Message from admin
    private Timestamp timestamp;
    private RegisteredUser user; //store user details
    
    public Message() {
    	
    }
    
	public Message(int messageId, int userId, int adminId, String userMessage, String adminMessage,
			Timestamp timestamp, RegisteredUser user) {
		super();
		this.messageId = messageId;
		this.userId = userId;
		this.adminId = adminId;
		this.userMessage = userMessage;
		this.adminMessage = adminMessage;
		this.timestamp = timestamp;
		this.user = user;
	}

	public int getMessageId() {
		return messageId;
	}

	public void setMessageId(int messageId) {
		this.messageId = messageId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getAdminId() {
		return adminId;
	}

	public void setAdminId(int adminId) {
		this.adminId = adminId;
	}

	public String getUserMessage() {
		return userMessage;
	}

	public void setUserMessage(String userMessage) {
		this.userMessage = userMessage;
	}

	public String getAdminMessage() {
		return adminMessage;
	}

	public void setAdminMessage(String adminMessage) {
		this.adminMessage = adminMessage;
	}

	public Timestamp getTimestamp() {
		return timestamp;
	}

	public void setTimestamp(Timestamp timestamp) {
		this.timestamp = timestamp;
	}
    
    
    public RegisteredUser getRegisteredUser() {
        return user;
    }

    public void setRegisteredUser(RegisteredUser user) {
        this.user = user;
    }

}
