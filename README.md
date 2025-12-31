# **Complaint Management System** 🚨

A modern, animated web application for submitting and tracking complaints with a sleek user interface and smooth animations. Built with Jakarta EE, MySQL, and responsive design.

## **Live Demo**
```
http://localhost:8080/ComplaintManagementSystem/
```

## **✨ Features**

### **Core Functionality**
- ✅ Submit new complaints with auto-generated Ticket IDs
- ✅ Check complaint status in real-time
- ✅ View detailed complaint information
- ✅ Persistent success messages (no auto-hide)
- ✅ Form validation with instant feedback

### **UI/UX Enhancements**
- 🎨 Modern gradient design with animations
- 📱 Fully responsive for all devices
- 🔄 Smooth tab switching with transitions
- 🎯 Interactive elements with hover effects
- 📊 Visual status indicators with progress bars
- 🎭 Loading animations with spinners

### **Technical Features**
- 🛡️ MySQL database with auto-increment IDs
- 🔐 Prepared statements for security
- 📦 MVC architecture with DAO pattern
- 🌐 Jakarta EE 9+ (Tomcat 10.1 compatible)
- 🚀 AJAX-like form submissions
- 📝 Session management for message persistence

## **🖥️ Technology Stack**

| Technology | Version | Purpose |
|------------|---------|---------|
| **Backend** | Jakarta EE 9+ | Servlet framework |
| **Frontend** | HTML5, CSS3, JavaScript | User interface |
| **Database** | MySQL 8.0+ | Data storage |
| **Server** | Apache Tomcat 10.1+ | Application server |
| **Build Tool** | Eclipse IDE | Development environment |

## **📁 Project Structure**

```
ComplaintManagementSystem/
├── src/
│   ├── com.controller/
│   │   └── ComplaintServlet.java     # Main servlet controller
│   ├── com.dao/
│   │   └── ComplaintDAO.java         # Database operations
│   ├── com.model/
│   │   └── Complaint.java            # Data model class
│   └── com.utils/
│       └── DatabaseConnection.java   # DB connection utility
├── WebContent/
│   ├── WEB-INF/
│   │   ├── lib/                      # JAR dependencies
│   │   └── web.xml                   # Deployment descriptor
│   ├── css/
│   │   └── style.css                 # Main styles with animations
│   ├── js/
│   │   └── script.js                 # Interactive functionality
│   ├── complaint.jsp                 # Main page with forms
│   └── viewStatus.jsp                # Status display page
└── README.md
```

## **🚀 Installation Guide**

### **Prerequisites**
1. **Eclipse IDE** (2021+ recommended)
2. **Apache Tomcat 10.1+**
3. **MySQL 8.0+**
4. **Java JDK 11+**

### **Step 1: Database Setup**
```sql
CREATE DATABASE complaint_db;
USE complaint_db;

CREATE TABLE complaints (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    issue_type VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    status ENUM('PENDING', 'IN_PROGRESS', 'RESOLVED') DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ticket_id VARCHAR(20) UNIQUE
);
```

### **Step 2: Eclipse Setup**
1. **Import Project**: File → Import → Existing Projects into Workspace
2. **Configure Server**: Window → Show View → Servers → Add Tomcat 10.1
3. **Add Dependencies**: Copy JAR files to `WebContent/WEB-INF/lib/`:
   - `mysql-connector-java-8.0.33.jar`
   - `jakarta.servlet.jsp.jstl-3.0.0.jar`

### **Step 3: Configuration**
Update database credentials in `DatabaseConnection.java`:
```java
private static final String URL = "jdbc:mysql://localhost:3306/complaint_db";
private static final String USER = "your_username";
private static final String PASSWORD = "your_password";
```

### **Step 4: Run Application**
1. Right-click project → Run As → Run on Server
2. Access: `http://localhost:8080/ComplaintManagementSystem/`

## **🎮 User Guide**

### **Submitting a Complaint**
1. Navigate to "Submit Complaint" tab
2. Fill in all required fields:
   - Full Name
   - Email Address
   - Issue Type
   - Detailed Description
3. Click "Submit Complaint"
4. **Save your Ticket ID** displayed in success message

### **Checking Status**
**Three ways to check status:**
1. **Direct Click**: Click on the Ticket ID in success message
2. **Tab Method**: Switch to "Check Status" tab → Enter Ticket ID → Submit
3. **Direct URL**: `http://localhost:8080/ComplaintManagementSystem/complaint?action=check&ticketId=TICKET123`

### **Status Indicators**
- 🔴 **PENDING**: Yellow badge - Complaint received, awaiting review
- 🔵 **IN_PROGRESS**: Blue badge - Under investigation
- ✅ **RESOLVED**: Green badge - Issue resolved

## **🔧 Troubleshooting**

### **Common Issues & Solutions**

| Issue | Solution |
|-------|----------|
| **404 Error** | Check Tomcat server is running, project is deployed |
| **Database Connection Failed** | Verify MySQL credentials, service is running |
| **Tabs Not Switching** | Check browser console for JavaScript errors |
| **Form Not Submitting** | Validate all required fields are filled |
| **No Success Message** | Check servlet redirect and JSP attribute names |

### **Debug Mode**
Add to `ComplaintServlet.java`:
```java
System.out.println("=== DEBUG ===");
System.out.println("Action: " + request.getParameter("action"));
System.out.println("Ticket ID: " + request.getParameter("ticketId"));
```

## **🎨 Design Features**

### **Animations**
- **Fade In/Out**: Page elements, alerts
- **Slide Effects**: Form transitions
- **Pulse Animation**: Success messages
- **Bounce Effects**: Status badges
- **Ripple Effects**: Button clicks

### **Color Scheme**
- Primary: `#4361ee` (Blue)
- Secondary: `#3a0ca3` (Dark Blue)
- Success: `#4cc9f0` (Cyan)
- Warning: `#f72585` (Pink)
- Background: Gradient blue/purple

### **Responsive Breakpoints**
- **Desktop**: > 1200px (Full animations)
- **Tablet**: 768px - 1200px (Reduced animations)
- **Mobile**: < 768px (Essential animations only)

## **📊 Database Schema Details**

```sql
-- Additional useful queries:

-- View all complaints
SELECT * FROM complaints ORDER BY created_at DESC;

-- Update complaint status
UPDATE complaints SET status = 'IN_PROGRESS' WHERE ticket_id = 'TICKET123';

-- Search by email
SELECT * FROM complaints WHERE email LIKE '%@example.com%';

-- Monthly statistics
SELECT 
    DATE_FORMAT(created_at, '%Y-%m') as month,
    COUNT(*) as total,
    SUM(status = 'RESOLVED') as resolved,
    SUM(status = 'PENDING') as pending
FROM complaints 
GROUP BY month 
ORDER BY month DESC;
```

## **🔒 Security Features**

1. **Prepared Statements**: Prevent SQL injection
2. **Input Validation**: Client and server-side validation
3. **Session Management**: Secure message persistence
4. **XSS Prevention**: Output encoding in JSP
5. **CSRF Protection**: Form token validation (recommended addition)

## **🚀 Performance Optimizations**

- **Minified CSS/JS** for production
- **Database connection pooling**
- **Cached static resources**
- **Lazy loading for images** (if added)
- **Compressed responses** via Tomcat

## **📈 Future Enhancements**

### **Planned Features**
- [ ] Email notifications on status change
- [ ] File attachment support
- [ ] Admin dashboard
- [ ] SMS alerts
- [ ] Customer rating system
- [ ] Analytics dashboard
- [ ] REST API endpoints
- [ ] Mobile app version

### **Technical Improvements**
- [ ] Docker containerization
- [ ] CI/CD pipeline
- [ ] Unit testing suite
- [ ] Load testing scripts
- [ ] Database migration scripts

## **👨‍💻 Developer Guide**

### **Code Style**
- **Java**: CamelCase, meaningful variable names
- **JSP**: Minimal scriptlets, use JSTL where possible
- **CSS**: BEM methodology for class names
- **JS**: ES6+ with proper error handling


```



## **📞 Support**

### **Getting Help**
- **Documentation**: Check this README first
- **Issues**: GitHub issue tracker
- **Email**: support@complaintsystem.com

### **Debugging Tips**
1. Check Tomcat logs in Eclipse Console
2. Use browser Developer Tools (F12)
3. Enable MySQL query logging
4. Add debug print statements in servlet

## **📄 License**

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## **🙏 Acknowledgments**

- Icons by [Font Awesome](https://fontawesome.com)
- Gradients from [uiGradients](https://uigradients.com)
- Inspiration from modern help desk systems
- Tomcat community for excellent documentation

---

**⭐ Star this repo if you found it helpful!**

**🐛 Found a bug?** [Open an issue](https://github.com/yourusername/complaint-system/issues)

**💡 Have an idea?** Submit a feature request!

---
*Last Updated: December 2024*  
*Version: 1.0.0*  
*Compatible with: Tomcat 10.1+, MySQL 8.0+, Java 11+*
