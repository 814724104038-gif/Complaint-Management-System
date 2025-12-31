document.addEventListener('DOMContentLoaded', function() {
    // Tab switching
    const tabs = document.querySelectorAll('.nav-tab');
    const tabContents = document.querySelectorAll('.tab-content');
    
    tabs.forEach(tab => {
        tab.addEventListener('click', () => {
            const target = tab.getAttribute('data-target');
            
            // Update active tab
            tabs.forEach(t => t.classList.remove('active'));
            tab.classList.add('active');
            
            // Show target content
			tabContents.forEach(content => {
			    content.style.display = 'none';  // HIDE all tabs
			    if (content.id === target) {
			        content.style.display = 'block';  // SHOW only target tab
			        content.classList.add('active');
			    } else {
			        content.classList.remove('active');
			    }
			});
        });
    });
    
    // Form validation
    const complaintForm = document.getElementById('complaintForm');
    if (complaintForm) {
        complaintForm.addEventListener('submit', function(e) {
            const name = document.getElementById('name').value.trim();
            const email = document.getElementById('email').value.trim();
            const description = document.getElementById('description').value.trim();
            
            if (!name || !email || !description) {
                e.preventDefault();
                showAlert('Please fill in all required fields', 'error');
                return false;
            }
            
            if (!isValidEmail(email)) {
                e.preventDefault();
                showAlert('Please enter a valid email address', 'error');
                return false;
            }
            
            // Show loading animation
            const submitBtn = complaintForm.querySelector('button[type="submit"]');
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<span class="loader"></span> Submitting...';
            submitBtn.disabled = true;
        });
    }
    
    // Status check form
    const statusForm = document.getElementById('statusForm');
    if (statusForm) {
        statusForm.addEventListener('submit', function(e) {
            const ticketId = document.getElementById('ticketId').value.trim();
            
            if (!ticketId) {
                e.preventDefault();
                showAlert('Please enter your Ticket ID', 'error');
                return false;
            }
        });
    }
    
    // Auto-hide alerts after 5 seconds
	// Auto-hide ONLY error messages after 5 seconds
	const alerts = document.querySelectorAll('.alert');
	alerts.forEach(alert => {
	    // Only auto-hide error alerts, keep success messages
	    if (alert.classList.contains('alert-error')) {
	        setTimeout(() => {
	            alert.style.opacity = '0';
	            alert.style.transform = 'translateY(-20px)';
	            setTimeout(() => {
	                if (alert.parentNode) {
	                    alert.parentNode.removeChild(alert);
	                }
	            }, 300);
	        }, 5000);
	    }
	    // Success messages stay forever
	});
    
    // Add floating label effect
    const formControls = document.querySelectorAll('.form-control');
    formControls.forEach(control => {
        control.addEventListener('focus', () => {
            control.parentElement.classList.add('focused');
        });
        
        control.addEventListener('blur', () => {
            if (!control.value) {
                control.parentElement.classList.remove('focused');
            }
        });
        
        // Check initial value
        if (control.value) {
            control.parentElement.classList.add('focused');
        }
    });
    
    // Add typing animation for ticket ID if present
    const ticketDisplay = document.querySelector('.ticket-id');
    if (ticketDisplay) {
        const ticketId = ticketDisplay.textContent;
        ticketDisplay.textContent = '';
        let i = 0;
        
        function typeWriter() {
            if (i < ticketId.length) {
                ticketDisplay.textContent += ticketId.charAt(i);
                i++;
                setTimeout(typeWriter, 50);
            }
        }
        
        typeWriter();
    }
    
    // Helper functions
    function isValidEmail(email) {
        const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return re.test(email);
    }
    
    function showAlert(message, type) {
        const alertDiv = document.createElement('div');
        alertDiv.className = `alert alert-${type}`;
        alertDiv.textContent = message;
        
        // Add animation classes
        alertDiv.style.opacity = '0';
        alertDiv.style.transform = 'translateY(-20px)';
        
        const content = document.querySelector('.content');
        content.insertBefore(alertDiv, content.firstChild);
        
        // Trigger animation
        setTimeout(() => {
            alertDiv.style.opacity = '1';
            alertDiv.style.transform = 'translateY(0)';
        }, 10);
        
        // Auto remove
        setTimeout(() => {
            alertDiv.style.opacity = '0';
            alertDiv.style.transform = 'translateY(-20px)';
            setTimeout(() => alertDiv.remove(), 300);
        }, 5000);
    }
});