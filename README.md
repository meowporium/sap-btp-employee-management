# SAP BTP Employee Management System (Capstone)

A professional-grade Human Resources management application built using the **SAP Cloud Application Programming Model (CAP)**. This project serves as a capstone implementation for the SAP BTP Developer's Guide learning path.

## 🚀 Key Features

- **Employee Directory:** Full lifecycle management of employee records.
- **Leave Management:** Custom bound actions for approving/rejecting leave requests with applicability checks.
- **Attendance Tracking:** Integrated attendance logging system.
- **Advanced Security:** Role-Based Access Control (RBAC) using XSUAA roles (Admin vs. Viewer).
- **Data Privacy:** Role-based field masking (e.g., hiding Salary data for non-admins).
- **Fiori Elements Ready:** Built-in UI annotations for List Reports and Object Pages.
- **Localization:** Full i18n support for multi-language environments.

## 🛠️ Technical Stack

- **Framework:** SAP CAP (Cloud Application Programming Model)
- **Runtime:** Node.js
- **Database:** SQLite (Local) / SAP HANA (Cloud)
- **UI:** SAP Fiori Elements (Annotated OData V4)
- **Security:** XSUAA / CAP `@restrict` annotations

## 📖 Learning Context
This project was developed to demonstrate proficiency in:
- Developing extensions with CAP (SAP BTP Developer's Guide)
- Cloud application development in SAP Business Application Studio
- Developing Applications for SAP BTP, Cloud Foundry runtime
- Developing Applications in SAP BTP, Kyma Runtime

## 🚦 Getting Started
1. Clone the repository
2. Run `npm install`
3. Start the project with `cds watch`
