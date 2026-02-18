# First-Time Onboarding Flow

This document describes the flow when a user signs in for the first time.

```mermaid
graph TD
    A[User Login] --> B{Is First Time?}
    B -- Yes --> C[Choose Exam Type]
    C --> D[Available Exams: <br/> JLPT, NAT-TEST, etc.]
    D --> E[Navigate to Home Page]
    B -- No --> E
```
