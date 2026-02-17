package com.onlinefood.model;

public class SignInRequest {
    private String userName;
    private String password;
    
    public SignInRequest() {
    }

    public SignInRequest(String userName, String password) {
        this.userName = userName;
        this.password = password;
    }

    // Getters and Setters
    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}