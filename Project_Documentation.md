# Project Documentation: SAP BTP Employee Management System

**Author:** Pratham Singh Bhandari  
**Version:** 1.0.0  
**Date:** April 17, 2026  
**Category:** Capstone Project - SAP BTP Development  

---

## 1. Executive Summary
The **SAP BTP Employee Management System** is a cloud-native Human Resources application designed to streamline employee record-keeping, leave management, and attendance tracking. Built using the **SAP Cloud Application Programming Model (CAP)**, the system leverages modern architectural patterns to ensure scalability, security, and a premium user experience via **SAP Fiori Elements**.

## 2. System Architecture
The application follows the **SAP BTP Golden Path** for cloud-native development:

- **Frontend:** SAP Fiori Elements (OData V4) for a consistent, responsive UI.
- **Backend:** Node.js runtime using the SAP CAP framework.
- **Database:** SAP HANA (Production) / SQLite (Development).
- **Security:** SAP BTP XSUAA for Identity and Access Management (IAM).
- **Deployment:** Multi-Target Application (MTA) for Cloud Foundry and Kyma.

## 3. Data Model Design
The core data model is defined in `db/schema.cds` and emphasizes data integrity through structured relationships and enums.

### 3.1 Entities
- **Employees:** The central entity containing personal and professional details.
- **Departments:** A master data entity linked to employees via a 1-to-Many Association.
- **LeaveRequests:** Managed as a **Composition** of Employees, ensuring that leave history is intrinsically tied to the employee lifecycle.
- **Attendance:** A composition entity for tracking daily check-in/out logs.

### 3.2 Professional Data Integrity
To prevent data corruption, the system utilizes **Enums** for all status-driven fields:
- `Status`: Active, Inactive, On Leave.
- `LeaveStatus`: Pending, Approved, Rejected.
- `AttendanceStatus`: Present, Absent, Half-Day.

## 4. Service Layer & Business Logic
The service layer (`srv/hr-service.cds`) exposes the data model through OData V4 and implements complex business logic.

### 4.1 Bound Actions
The system uses **Bound Actions** for leave management, providing a cleaner API than traditional CRUD:
- `approve(decision)`: Transitions a leave request to 'Approved' and records the manager's name.
- `reject(reason)`: Transitions a leave request to 'Rejected' and records the rejection justification.

### 4.2 Applicability Logic
UI buttons for "Approve" and "Reject" are dynamically controlled by the `@sap.applicable` annotation, ensuring they only appear when a request is in the `Pending` state.

## 5. Security & Data Privacy
Security is a core pillar of the SAP BTP Developer's Guide.

### 5.1 Role-Based Access Control (RBAC)
The application defines two primary roles in `xs-security.json`:
- **Admin:** Full CRUD access and authority to approve/reject leaves.
- **Viewer:** Read-only access to basic employee records.

### 5.2 Data Masking (PII Protection)
To comply with global data privacy standards (like GDPR), the system implements **Role-Based Data Masking**. In `srv/hr-service.js`, the `salary` field is programmatically nullified for any user who does not possess the `Admin` role.

## 6. User Interface (Fiori Elements)
The UI is driven entirely by **CDS Annotations** in `srv/hr-service-ui.cds`, enabling a "No-Code" frontend that follows SAP’s latest Fiori Design Guidelines.

- **List Reports:** Featuring fuzzy search, filter bars, and status-based criticality colors.
- **Object Pages:** Organized with Facets and FieldGroups for a clean, hierarchical view of employee data.
- **Value Helps:** Integrated dropdowns and search helps for Departments.

## 7. Localization (i18n)
The system is ready for global deployment using `db/i18n/i18n.properties`. All field labels, button texts, and headers are externalized, making translation to other languages straightforward without code changes.

---

## 8. Deployment Guide
The project is configured for deployment via the `mta.yaml` descriptor:
1. **Build:** `mbt build`
2. **Deploy:** `cf deploy gen/mta_archives/employee-management-system_1.0.0.mtar`

---
*End of Documentation*
