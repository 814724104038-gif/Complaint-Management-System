<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.model.Complaint" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Status - Complaint Management System</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-search"></i> Complaint Status</h1>
            <p>Track the current status of your submitted complaint</p>
        </div>
        
        <div class="content">
            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i> ${errorMessage}
                </div>
            </c:if>
            
            <!-- Status Card -->
            <c:if test="${not empty complaint}">
                <%
                    Complaint complaint = (Complaint) request.getAttribute("complaint");
                    String statusClass = "";
                    switch(complaint.getStatus()) {
                        case "PENDING": statusClass = "status-pending"; break;
                        case "IN_PROGRESS": statusClass = "status-in-progress"; break;
                        case "RESOLVED": statusClass = "status-resolved"; break;
                    }
                %>
                
                <div class="status-card">
                    <h2 style="margin-bottom: 20px; color: white;">
                        <i class="fas fa-ticket-alt"></i> Complaint Details
                    </h2>
                    
                    <div class="status-item">
                        <span class="status-label">Ticket ID:</span>
                        <span class="status-value ticket-id">${complaint.ticketId}</span>
                    </div>
                    
                    <div class="status-item">
                        <span class="status-label">Status:</span>
                        <span class="status-value">
                            <span class="status-badge <%= statusClass %>">
                                <i class="fas fa-circle"></i> ${complaint.status}
                            </span>
                        </span>
                    </div>
                    
                    <div class="status-item">
                        <span class="status-label">Submitted By:</span>
                        <span class="status-value">${complaint.name}</span>
                    </div>
                    
                    <div class="status-item">
                        <span class="status-label">Email:</span>
                        <span class="status-value">${complaint.email}</span>
                    </div>
                    
                    <div class="status-item">
                        <span class="status-label">Issue Type:</span>
                        <span class="status-value">${complaint.issueType}</span>
                    </div>
                    
                    <div class="status-item">
                        <span class="status-label">Submitted On:</span>
                        <span class="status-value">
                            ${complaint.createdAt}
                        </span>
                    </div>
                    
                    <div class="status-item" style="border-bottom: none;">
                        <span class="status-label">Description:</span>
                    </div>
                    <div class="description-box">
                        <p>${complaint.description}</p>
                    </div>
                </div>
                
                <!-- Status Progress Bar -->
                <div class="progress-container" style="margin-top: 30px;">
                    <h3><i class="fas fa-tasks"></i> Status Progress</h3>
                    <div class="progress-bar">
                        <div class="progress-step <%= complaint.getStatus().equals("PENDING") ? "active" : "completed" %>">
                            <div class="step-circle">1</div>
                            <div class="step-label">Submitted</div>
                        </div>
                        <div class="progress-line"></div>
                        <div class="progress-step <%= complaint.getStatus().equals("IN_PROGRESS") ? "active" : 
                                                      complaint.getStatus().equals("RESOLVED") ? "completed" : "" %>">
                            <div class="step-circle">2</div>
                            <div class="step-label">In Progress</div>
                        </div>
                        <div class="progress-line"></div>
                        <div class="progress-step <%= complaint.getStatus().equals("RESOLVED") ? "active" : "" %>">
                            <div class="step-circle">3</div>
                            <div class="step-label">Resolved</div>
                        </div>
                    </div>
                </div>
            </c:if>
            
            <!-- Action Buttons -->
            <div class="btn-group" style="margin-top: 30px;">
                <a href="complaint.jsp" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Submit New Complaint
                </a>
                <a href="complaint?action=check" class="btn btn-secondary">
                    <i class="fas fa-search"></i> Check Another Status
                </a>
            </div>
        </div>
        
        <div class="footer">
            <p><i class="far fa-copyright"></i> 2024 Complaint Management System. All rights reserved.</p>
        </div>
    </div>
    
    <script src="js/script.js"></script>
</body>
</html>