# Software Requirements Specification (SRS)

## 1. Introduction

### 1.1 Purpose
This SRS describes the requirements for the Organ Donation and Procurement Network Management System, a web-based platform to manage organ donors, recipients, doctors, organizations, and transactions in a healthcare network.

### 1.2 Scope
The system enables registration, search, update, and management of users, donors, patients, doctors, organizations, and organ transactions. It provides secure login, data analytics, and reporting for administrators and staff.

### 1.3 Definitions
- **Donor:** A person who donates organs.
- **Patient/Recipient:** A person who receives an organ.
- **Doctor:** Medical professional managing transplants.
- **Organization:** Hospital or healthcare center.
- **Transaction:** Record of an organ donation event.

## 2. Overall Description

### 2.1 Product Perspective
- Web application using Flask (Python) backend, MySQL database, Bootstrap frontend.
- Accessible via browser on desktop and mobile.

### 2.2 Product Functions
- User authentication (login/logout)
- CRUD operations for users, donors, patients, doctors, organizations
- Organ availability and transaction management
- Search and reporting features
- Data analytics and statistics

### 2.3 User Classes
- **Admin:** Full access to all features
- **Doctor:** Manage patients and donations
- **Staff:** Data entry and search
- **Donor/Patient:** View and update own details

### 2.4 Operating Environment
- Windows OS, Python 3.x, MySQL 8.x, modern web browser

### 2.5 Design and Implementation Constraints
- Must use Flask, MySQL, Bootstrap
- Secure handling of user data

### 2.6 User Documentation
- User manual (to be provided)
- Inline help on forms

## 3. System Features

### 3.1 User Management
- Register, update, delete users
- Assign roles (admin, doctor, staff, donor, patient)

### 3.2 Donor/Patient Management
- Register as donor or patient
- Record organ details, medical history
- Search for matching donors/patients

### 3.3 Doctor and Organization Management
- Add/update doctor and organization details
- Assign doctors to patients

### 3.4 Organ and Transaction Management
- Record available organs
- Log donation and transplant transactions
- Track organ status (ready, pending, completed)

### 3.5 Search and Reporting
- Search by name, ID, organ, status
- Generate statistics (number of donations, transplants, etc.)

### 3.6 Security
- User authentication
- Session management
- Input validation

## 4. External Interface Requirements

### 4.1 User Interfaces
- Responsive web UI (Bootstrap)
- Forms for all CRUD operations
- Dashboard for statistics

### 4.2 Hardware Interfaces
- Standard PC or laptop

### 4.3 Software Interfaces
- MySQL database
- Python Flask web server

### 4.4 Communications Interfaces
- HTTP/HTTPS

## 5. Other Requirements
- Data backup and recovery
- Audit logs for critical actions
- Scalability for more users/records

---

*End of SRS Document*