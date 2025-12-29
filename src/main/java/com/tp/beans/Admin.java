package com.tp.beans;
import java.io.Serializable;

public class Admin implements Serializable {
    private int id;
    private String username;
    public Admin() {}
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
}