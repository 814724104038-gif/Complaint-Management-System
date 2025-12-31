package com.controller;

import com.dao.ComplaintDAO;
import com.model.Complaint;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


public class ComplaintServlet extends HttpServlet {
    private ComplaintDAO complaintDAO;
    
    @Override
    public void init() {
        complaintDAO = new ComplaintDAO();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("submit".equals(action)) {
            submitComplaint(request, response);
        } else if ("check".equals(action)) {
            checkStatus(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        
        if ("check".equals(action)) {
            checkStatus(request, response);
        } else {
            request.getRequestDispatcher("/complaint.jsp").forward(request, response);
        }
    }
    
    private void submitComplaint(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String issueType = request.getParameter("issueType");
        String description = request.getParameter("description");
        
        Complaint complaint = new Complaint(name, email, issueType, description);
        String ticketId = complaintDAO.submitComplaint(complaint);
        
        if (ticketId != null) {
            request.setAttribute("successMessage", "Complaint submitted successfully!");
            request.setAttribute("ticketId", ticketId);
        } else {
            request.setAttribute("errorMessage", "Failed to submit complaint. Please try again.");
        }
        
        request.getRequestDispatcher("/complaint.jsp").forward(request, response);
    }
    
    private void checkStatus(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String ticketId = request.getParameter("ticketId");
        Complaint complaint = complaintDAO.getComplaintByTicketId(ticketId);
        
        if (complaint != null) {
            request.setAttribute("complaint", complaint);
        } else {
            request.setAttribute("errorMessage", "No complaint found with Ticket ID: " + ticketId);
        }
        
        request.getRequestDispatcher("/viewStatus.jsp").forward(request, response);
    }
}