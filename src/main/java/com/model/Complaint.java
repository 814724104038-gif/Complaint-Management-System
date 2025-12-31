package com.model;

import java.time.LocalDateTime;

public class Complaint {
    private int id;
    private String name;
    private String email;
    private String issueType;
    private String description;
    private String status;
    private LocalDateTime createdAt;
    private String ticketId;
    
    // Constructors
    public Complaint() {}
    
    public Complaint(String name, String email, String issueType, String description) {
        this.name = name;
        this.email = email;
        this.issueType = issueType;
        this.description = description;
        this.status = "PENDING";
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getIssueType() { return issueType; }
    public void setIssueType(String issueType) { this.issueType = issueType; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    
    public String getTicketId() { return ticketId; }
    public void setTicketId(String ticketId) { this.ticketId = ticketId; }
}