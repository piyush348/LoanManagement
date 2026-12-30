# 🏦 Loan Management System

A Salesforce-based Loan Management System built using **Salesforce Lightning Web Components (LWC), Apex, and Salesforce Custom Objects**.

This project is designed to manage loan applications, store customer information, track loan eligibility, and display loan details through a centralized dashboard.

## 🚀 Project Overview

The Loan Management System provides a simple interface for managing loan applications within Salesforce. It allows users to submit loan application details and view loan records in a dashboard.

The main objective of this project is to gain practical experience with Salesforce development, including LWC, Apex controllers, data handling, and Salesforce metadata.

## ✨ Features

- **Loan Application Form:** Create and submit new loan applications.
- **Loan Dashboard:** View loan application records in a tabular format.
- **Customer Information:** Display associated customer details.
- **Loan Amount:** Display loan amounts.
- **Monthly EMI:** View monthly EMI details.
- **Eligibility Status:** Track loan eligibility.
- **Loan Status:** Monitor the current status of applications.
- **Search Functionality:** Search loan applications by application name or customer name.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Salesforce Platform | Application development |
| Lightning Web Components (LWC) | User interface |
| Apex | Backend business logic |
| SOQL | Salesforce data querying |
| HTML | Component structure |
| JavaScript | Frontend functionality |
| CSS / SLDS | Styling and responsive UI |
| VS Code | Development environment |
| Salesforce CLI | Deployment |

## 📂 Project Structure

```text
LoanManagementSystem/
│
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           │   └── LoanDashboardController.cls
│           │
│           ├── lwc/
│           │   ├── loanApplicationForm/
│           │   │   ├── loanApplicationForm.html
│           │   │   ├── loanApplicationForm.js
│           │   │   └── loanApplicationForm.js-meta.xml
│           │   │
│           │   └── loanDashboard/
│           │       ├── loanDashboard.html
│           │       ├── loanDashboard.js
│           │       └── loanDashboard.js-meta.xml
│           │
│           └── objects/
│
└── README.md
```

*Note: Update the folder structure according to the actual components and metadata in your repository.*

## ⚙️ Salesforce Setup

1. Clone this repository:

```bash
git clone https://github.com/YOUR-USERNAME/LoanManagementSystem.git
```

2. Open the project in Visual Studio Code.

3. Make sure Salesforce CLI and Salesforce Extension Pack are installed.

4. Connect your Salesforce Developer Org:

```bash
sf org login web
```

5. Deploy the source code:

```bash
sf project deploy start
```

6. Open your Salesforce Org and navigate to Lightning App Builder.

7. Add and activate the Loan Dashboard and Loan Application Form components on your Salesforce pages.

## 🎯 Learning Objectives

Through this project, I gained practical experience with:

- Building Lightning Web Components.
- Understanding Apex controllers.
- Fetching Salesforce records using SOQL.
- Working with Salesforce Custom Objects and Fields.
- Passing data between Apex and LWC.
- Using the `@wire` decorator.
- Implementing search and filtering functionality.
- Deploying Salesforce components using VS Code.

## 🔮 Future Enhancements

- Loan approval and rejection workflow.
- Automated EMI calculation.
- Loan application status updates.
- Customer-wise loan history.
- Dashboard reports and visual analytics.
- Role-based access and permissions.

## 👨‍💻 Developer

**Piyush Chaturvedi**

Aspiring Salesforce Developer | Java | Apex | LWC | SOQL

- GitHub: https://github.com/piyush348
- LinkedIn: https://www.linkedin.com/in/piyushchaturvedi01/

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**Built as my first Salesforce development project to strengthen my practical understanding of Salesforce development.**