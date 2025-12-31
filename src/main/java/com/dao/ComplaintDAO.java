package com.dao;

import com.model.Complaint;
import com.utils.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ComplaintDAO {
    
    // Submit complaint
    public String submitComplaint(Complaint complaint) {
        String ticketId = null;
        String sql = "INSERT INTO complaints (name, email, issue_type, description) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setString(1, complaint.getName());
            pstmt.setString(2, complaint.getEmail());
            pstmt.setString(3, complaint.getIssueType());
            pstmt.setString(4, complaint.getDescription());
            
            int affectedRows = pstmt.executeUpdate();
            
            if (affectedRows > 0) {
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    int id = rs.getInt(1);
                    ticketId = getTicketIdById(id);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ticketId;
    }
    
    // Get ticket ID by complaint ID
    private String getTicketIdById(int id) throws SQLException {
        String sql = "SELECT ticket_id FROM complaints WHERE id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getString("ticket_id");
            }
        }
        return null;
    }
    
    // Get complaint by ticket ID
    public Complaint getComplaintByTicketId(String ticketId) {
        Complaint complaint = null;
        String sql = "SELECT * FROM complaints WHERE ticket_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, ticketId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                complaint = new Complaint();
                complaint.setId(rs.getInt("id"));
                complaint.setName(rs.getString("name"));
                complaint.setEmail(rs.getString("email"));
                complaint.setIssueType(rs.getString("issue_type"));
                complaint.setDescription(rs.getString("description"));
                complaint.setStatus(rs.getString("status"));
                complaint.setTicketId(rs.getString("ticket_id"));
                complaint.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return complaint;
    }
    
    // Get all complaints (for admin view if needed)
    public List<Complaint> getAllComplaints() {
        List<Complaint> complaints = new ArrayList<>();
        String sql = "SELECT * FROM complaints ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Complaint complaint = new Complaint();
                complaint.setId(rs.getInt("id"));
                complaint.setName(rs.getString("name"));
                complaint.setEmail(rs.getString("email"));
                complaint.setIssueType(rs.getString("issue_type"));
                complaint.setDescription(rs.getString("description"));
                complaint.setStatus(rs.getString("status"));
                complaint.setTicketId(rs.getString("ticket_id"));
                complaint.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                complaints.add(complaint);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return complaints;
    }
}