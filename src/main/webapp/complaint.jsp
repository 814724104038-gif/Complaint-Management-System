<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Management System</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Simple tab styling */
        .tabs-container {
            display: flex;
            margin-bottom: 30px;
            border-bottom: 2px solid #4361ee;
        }
        .tab-btn {
            padding: 15px 30px;
            background: #f8f9fa;
            border: none;
            border-bottom: 3px solid transparent;
            font-size: 16px;
            font-weight: 600;
            color: #666;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .tab-btn:hover {
            background: #e9ecef;
            color: #4361ee;
        }
        .tab-btn.active {
            background: white;
            color: #4361ee;
            border-bottom: 3px solid #4361ee;
        }
        .tab-content {
            display: none;
            padding: 20px;
            animation: fadeIn 0.5s ease;
        }
        .tab-content.active {
            display: block;
        }
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        /* Success message stays until manually closed */
        .success-message {
            background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
            border: 1px solid #c3e6cb;
            color: #155724;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .success-message h3 {
            margin-top: 0;
            color: #155724;
        }
        .ticket-display {
            background: white;
            padding: 15px;
            border-radius: 8px;
            margin: 15px 0;
            border: 2px dashed #28a745;
            font-family: monospace;
            font-size: 20px;
            font-weight: bold;
            color: #155724;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        .ticket-display:hover {
            background: #f8fff9;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.2);
        }
        .close-btn {
            float: right;
            background: none;
            border: none;
            color: #666;
            font-size: 18px;
            cursor: pointer;
            padding: 0;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .close-btn:hover {
            background: rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-headset"></i> Complaint Management System</h1>
            <p>Submit your complaints and track their status in real-time</p>
        </div>
        
        <!-- SUCCESS MESSAGE - STAYS UNTIL MANUALLY CLOSED -->
        <% 
            String successMessage = (String) request.getAttribute("successMessage");
            String ticketId = (String) request.getAttribute("ticketId");
            
            // Check if we should show success message
            boolean showSuccess = successMessage != null && ticketId != null;
            
            // Also check session for persistent messages
            if (session.getAttribute("lastSuccess") != null) {
                showSuccess = true;
                successMessage = (String) session.getAttribute("lastSuccess");
                ticketId = (String) session.getAttribute("lastTicket");
            }
        %>
        
        <% if (showSuccess) { %>
            <div class="success-message" id="successMessage">
                <button class="close-btn" onclick="document.getElementById('successMessage').style.display='none'">
                    <i class="fas fa-times"></i>
                </button>
                <h3><i class="fas fa-check-circle"></i> Complaint Submitted Successfully!</h3>
                <p>Your complaint has been registered. Please save your Ticket ID for future reference.</p>
                
                <div class="ticket-display" onclick="checkThisTicket('<%= ticketId %>')">
                    <div style="font-size: 14px; color: #666; margin-bottom: 5px;">Your Ticket ID:</div>
                    <div style="font-size: 24px;"><%= ticketId %></div>
                    <div style="font-size: 12px; color: #666; margin-top: 5px;">
                        <i class="fas fa-mouse-pointer"></i> Click to check status
                    </div>
                </div>
                
                <div style="margin-top: 20px; display: flex; gap: 15px;">
                    <button onclick="checkThisTicket('<%= ticketId %>')" 
                            style="padding: 12px 25px; background: #28a745; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600;">
                        <i class="fas fa-search"></i> Check Status Now
                    </button>
                    
                    <button onclick="switchToStatusTab('<%= ticketId %>')" 
                            style="padding: 12px 25px; background: #17a2b8; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600;">
                        <i class="fas fa-exchange-alt"></i> Switch to Status Tab
                    </button>
                    
                    <a href="complaint?action=check&ticketId=<%= ticketId %>" 
                       style="padding: 12px 25px; background: #6f42c1; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center;">
                        <i class="fas fa-external-link-alt"></i> Open in New Tab
                    </a>
                </div>
            </div>
        <% } %>
        
        <!-- ERROR MESSAGE -->
        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error" style="margin-bottom: 30px;">
                <i class="fas fa-exclamation-circle"></i> <%= request.getAttribute("errorMessage") %>
                <button onclick="this.parentElement.style.display='none'" 
                        style="float:right; background:none; border:none; color:#666; cursor:pointer;">
                    <i class="fas fa-times"></i>
                </button>
            </div>
        <% } %>
        
        <!-- SIMPLE TABS -->
        <div class="tabs-container">
            <button class="tab-btn active" onclick="showTab('submitTab')">Submit Complaint</button>
            <button class="tab-btn" onclick="showTab('statusTab')">Check Status</button>
        </div>
        
        <!-- SUBMIT COMPLAINT TAB -->
        <div id="submitTab" class="tab-content active">
            <h2><i class="fas fa-paper-plane"></i> Submit Your Complaint</h2>
            <p class="subtitle">Fill out the form below to submit your complaint</p>
            
            <form action="complaint" method="post" onsubmit="return validateSubmitForm()">
                <input type="hidden" name="action" value="submit">
                
                <div class="form-group">
                    <label for="name"><i class="fas fa-user"></i> Full Name *</label>
                    <input type="text" id="name" name="name" class="form-control" 
                           placeholder="Enter your full name" required
                           value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>">
                </div>
                
                <div class="form-group">
                    <label for="email"><i class="fas fa-envelope"></i> Email Address *</label>
                    <input type="email" id="email" name="email" class="form-control" 
                           placeholder="Enter your email address" required
                           value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                </div>
                
                <div class="form-group">
                    <label for="issueType"><i class="fas fa-tags"></i> Issue Type *</label>
                    <select id="issueType" name="issueType" class="form-control" required>
                        <option value="">Select issue type</option>
                        <option value="Technical" <%= "Technical".equals(request.getParameter("issueType")) ? "selected" : "" %>>Technical Issue</option>
                        <option value="Billing" <%= "Billing".equals(request.getParameter("issueType")) ? "selected" : "" %>>Billing Problem</option>
                        <option value="Service" <%= "Service".equals(request.getParameter("issueType")) ? "selected" : "" %>>Service Quality</option>
                        <option value="Product" <%= "Product".equals(request.getParameter("issueType")) ? "selected" : "" %>>Product Issue</option>
                        <option value="Other" <%= "Other".equals(request.getParameter("issueType")) ? "selected" : "" %>>Other</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="description"><i class="fas fa-comment-dots"></i> Description *</label>
                    <textarea id="description" name="description" class="form-control" 
                              placeholder="Please describe your issue in detail..." 
                              rows="5" required><%= request.getParameter("description") != null ? request.getParameter("description") : "" %></textarea>
                </div>
                
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="submitBtn">
                        <i class="fas fa-paper-plane"></i> Submit Complaint
                    </button>
                    <button type="reset" class="btn btn-secondary">
                        <i class="fas fa-redo"></i> Reset Form
                    </button>
                </div>
            </form>
        </div>
        
        <!-- CHECK STATUS TAB -->
        <div id="statusTab" class="tab-content">
            <h2><i class="fas fa-search"></i> Check Complaint Status</h2>
            <p class="subtitle">Enter your Ticket ID to check the status of your complaint</p>
            
            <form action="complaint" method="get" onsubmit="return validateStatusForm()">
                <input type="hidden" name="action" value="check">
                
                <div class="form-group">
                    <label for="ticketIdInput"><i class="fas fa-ticket-alt"></i> Ticket ID *</label>
                    <input type="text" id="ticketIdInput" name="ticketId" class="form-control" 
                           placeholder="Enter your Ticket ID (e.g., TICKET001234)" required>
                    <small class="form-text">You received this ID when you submitted your complaint</small>
                </div>
                
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="checkBtn">
                        <i class="fas fa-search"></i> Check Status
                    </button>
                    <button type="button" class="btn btn-secondary" onclick="showTab('submitTab')">
                        <i class="fas fa-plus"></i> Submit New Complaint
                    </button>
                </div>
            </form>
            
            <!-- DIRECT LINK EXAMPLE -->
            <div style="margin-top: 30px; padding: 15px; background: #f8f9fa; border-radius: 8px;">
                <p><strong>Quick Access:</strong> You can also check status directly using this URL format:</p>
                <code style="background: white; padding: 10px; border-radius: 5px; display: block; margin: 10px 0;">
                    http://localhost:8080/ComplaintManagementSystem/complaint?action=check&ticketId=YOUR_TICKET_ID
                </code>
            </div>
        </div>
        
        <div class="footer">
            <p><i class="far fa-copyright"></i> 2024 Complaint Management System. All rights reserved.</p>
            <p class="support">Need help? Contact support@complaintsystem.com</p>
        </div>
    </div>
    
    <!-- SIMPLE JAVASCRIPT THAT WORKS -->
    <script>
        // Tab switching - SIMPLE AND RELIABLE
        function showTab(tabId) {
            console.log("Switching to tab:", tabId);
            
            // Hide all tabs
            document.getElementById('submitTab').classList.remove('active');
            document.getElementById('statusTab').classList.remove('active');
            
            // Remove active class from all buttons
            document.querySelectorAll('.tab-btn').forEach(btn => {
                btn.classList.remove('active');
            });
            
            // Show selected tab
            document.getElementById(tabId).classList.add('active');
            
            // Activate corresponding button
            document.querySelectorAll('.tab-btn').forEach(btn => {
                if (btn.textContent.includes(tabId === 'submitTab' ? 'Submit' : 'Check')) {
                    btn.classList.add('active');
                }
            });
            
            // If switching to status tab, focus on input
            if (tabId === 'statusTab') {
                setTimeout(function() {
                    const input = document.getElementById('ticketIdInput');
                    if (input) {
                        input.focus();
                        input.select();
                    }
                }, 100);
            }
        }
        
        // Check status with ticket ID
        function checkThisTicket(ticketId) {
            // Direct URL - ALWAYS WORKS
            window.location.href = 'complaint?action=check&ticketId=' + ticketId;
        }
        
        // Switch to status tab and fill ticket
        function switchToStatusTab(ticketId) {
            showTab('statusTab');
            document.getElementById('ticketIdInput').value = ticketId;
        }
        
        // Form validation
        function validateSubmitForm() {
            const name = document.getElementById('name').value.trim();
            const email = document.getElementById('email').value.trim();
            const issueType = document.getElementById('issueType').value;
            const description = document.getElementById('description').value.trim();
            
            if (!name || !email || !issueType || !description) {
                alert('Please fill in all required fields');
                return false;
            }
            
            // Show loading
            const btn = document.getElementById('submitBtn');
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Submitting...';
            btn.disabled = true;
            
            return true;
        }
        
        function validateStatusForm() {
            const ticketId = document.getElementById('ticketIdInput').value.trim().toUpperCase();
            
            if (!ticketId) {
                alert('Please enter your Ticket ID');
                return false;
            }
            
            if (!ticketId.startsWith('TICKET')) {
                alert('Ticket ID should start with "TICKET"');
                return false;
            }
            
            // Show loading
            const btn = document.getElementById('checkBtn');
            btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Checking...';
            btn.disabled = true;
            
            return true;
        }
        
        // On page load
        window.onload = function() {
            console.log("Page loaded successfully");
            
            // Check URL for ticketId parameter
            const urlParams = new URLSearchParams(window.location.search);
            const ticketId = urlParams.get('ticketId');
            
            if (ticketId) {
                // Auto-switch to status tab and fill ticket
                showTab('statusTab');
                document.getElementById('ticketIdInput').value = ticketId;
            }
            
            // If there's a success message, auto-fill ticket in status form
            <% if (ticketId != null) { %>
                document.getElementById('ticketIdInput').value = '<%= ticketId %>';
            <% } %>
            
            // Make ticket ID in success message clickable
            const ticketDisplay = document.querySelector('.ticket-display');
            if (ticketDisplay) {
                ticketDisplay.style.cursor = 'pointer';
                ticketDisplay.title = 'Click to check status';
            }
        };
        
        // Add keyboard shortcut: Ctrl+1 for Submit, Ctrl+2 for Status
        document.addEventListener('keydown', function(e) {
            if (e.ctrlKey) {
                if (e.key === '1') {
                    e.preventDefault();
                    showTab('submitTab');
                } else if (e.key === '2') {
                    e.preventDefault();
                    showTab('statusTab');
                }
            }
        });
    </script>
</body>
</html>