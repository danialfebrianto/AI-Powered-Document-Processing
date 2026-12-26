# IntelliDocs AI
### AI-Powered Document Processing & Invoice Automation System

IntelliDocs AI is a workflow automation project designed to streamline invoice processing, data extraction, validation, approval, and finance notification operations.

Built using n8n, OpenAI integration, Supabase, PostgreSQL, and JavaScript.

---

## Project Overview

Businesses often handle invoices manually, resulting in repetitive administrative tasks, potential data entry errors, and inefficient approval processes.

IntelliDocs AI demonstrates how AI integration and workflow automation can transform these processes into a structured and connected system.

## Key Features

### 1. Document Intake & AI Extraction
- Receives invoice documents through webhooks.
- Extracts text from PDF documents.
- Cleans and normalizes invoice data.
- Integrates AI-powered invoice data extraction.
- Validates extracted invoice information.
- Stores invoice records in Supabase.

### 2. Invoice Verification & Approval
- Retrieves invoice records from the database.
- Validates approval requests.
- Supports approved and rejected decisions.
- Updates invoice approval status.
- Records reviewer information and approval notes.

### 3. Finance Notification & Reporting
- Receives invoice status updates.
- Generates structured finance notification messages.
- Creates notification logs.
- Stores notification records in Supabase.

## System Architecture

```text
Invoice PDF
    |
    v
Document Intake & AI Extraction
    |
    v
Invoice Validation
    |
    v
Supabase Database
    |
    v
Invoice Verification & Approval
    |
    v
Finance Notification & Reporting
    |
    v
Notification Logs
```

## Technology Stack

| Technology | Purpose |
|---|---|
| n8n | Workflow automation |
| OpenAI API | AI-powered data extraction integration |
| Supabase | Backend and database |
| PostgreSQL | Relational data storage |
| JavaScript | Data processing and validation |
| Webhooks | Workflow communication |
| REST API | System integration |

## Repository Structure

```text
intellidocs-ai/
├── README.md
├── .gitignore
├── workflow/
│   ├── 01-document-intake.json
│   ├── 02-invoice-approval.json
│   └── 03-finance-notification.json
├── database/
│   └── schema.sql
├── documentation/
│   ├── architecture.md
│   ├── testing.md
│   └── api-documentation.md
├── sample-documents/
│   └── README.md
└── screenshots/
    └── README.md
```

## Project Status

**Status: Working Prototype**

The three workflow structures have been developed and tested using sample invoice data
