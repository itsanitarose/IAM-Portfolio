# Microsoft Entra ID | Conditional Access Policy Design

## Overview

I configured a Microsoft Entra ID lab tenant and designed a Conditional Access policy to protect Finance users' access to cloud resources. The policy addresses compromised credentials, insecure devices and persistent browser sessions, while considering the impact on legitimate business access.

This project extends my identity management work from on-premises Active Directory to cloud identity security. CA001 was configured in report-only mode; enforcement and device compliance testing remain pending.

## Architecture

![Conditional Access decision flow](Diagrams/conditional-access-workflow.png)

The diagram shows expected policy outcomes, not observed sign-in results. Final access also depends on other applicable policies, session controls and resource permissions.

<BR>

## Lab Environment

- Dedicated Microsoft Entra ID lab tenant
- Microsoft Entra ID P2
- Five test users
- Two security groups: `Finance-Readers` (three users) and `HR-Admins` (two users)
- Security Defaults configured during initial tenant setup
- Microsoft Entra admin center

<BR>

## What This Project Demonstrates

- Cloud user and security group administration.
- Group-based Conditional Access policy design.
- MFA and device compliance requirements.
- Session control configuration.
- Report-only deployment and planning for safe enforcement.

<BR>

## Implementation

### 1. Identity and Access Configuration

I created five test identities and organised them into two security groups. Finance-Readers is the target group for CA001; HR-Admins is outside its intended scope.

[View Entra ID configuration results](Entra%20ID%20Configuration%20Results.md)

### 2. Conditional Access Policy Design

| Policy setting | Configuration | Reasoning |
|---|---|---|
| Policy | CA001 | Identify and track the control |
| Users | Finance-Readers | Target the intended business group |
| Resources | All cloud apps | Apply consistent access requirements to Finance users |
| Grant controls | Require MFA AND a compliant device | Both identity and device requirements must be satisfied |
| Sign-in frequency | Four hours | Limit the time before reauthentication is required at session evaluation |
| Persistent browser session | Never persistent | Reduce persistent browser sign-in exposure |
| Policy state | Report-only | Assess impact before enforcement |

[Conditional Access Policy Design (PDF)](Conditional%20Access%20Policy%20Design.pdf)

### 3. Risks and Dependencies

| Risk | Proposed safeguard |
|---|---|
| Incorrect group membership | Verify Finance-Readers membership before deployment |
| Users cannot satisfy MFA | Verify registration and authentication methods |
| Devices cannot meet compliance requirements | Establish and validate Intune enrolment and compliance |
| Administrative lockout | Establish and test emergency access accounts and exclusions |
| Loss of baseline protection | Verify Security Defaults status and ensure equivalent tenant-wide protections when transitioning to Conditional Access |
| Disruption to Finance operations | Pilot the policy and establish a rollback plan |

### 4. Proposed Testing and Deployment

These are planned tests, not completed results.

| Scenario | Expected CA001 outcome |
|---|---|
| Finance user, compliant device, MFA satisfied | Report-only: Success, if session controls are also satisfied |
| Finance user, non-compliant device | Report-only: Failure |
| Finance user, compliant device, MFA action needed | Report-only: User action required |
| HR user outside Finance-Readers | Report-only: Not applied |

Before enforcement, validate policy scope and emergency access, simulate scenarios with What If, review actual report-only sign-in logs and confirm device compliance. Maintain baseline tenant protection, run a controlled pilot and document rollback conditions.

<BR>

## Key Results & Validation

| Component | Status |
|---|---|
| Cloud tenant, five users and two groups | Configured |
| Conditional Access policy CA001 | Configured in report-only mode |
| MFA, device compliance and session requirements | Defined in policy |
| Functional sign-in testing | Pending |
| Intune compliance and emergency access validation | Pending |
| Policy enforcement | Not performed |

Security Defaults was configured during initial setup. Its current status and the equivalent baseline protections need to be confirmed before further deployment.

<BR>

## What I Learned

Building the policy was the easy part. Most of my time went into understanding how each access decision affects the wider identity system.

Every access rule introduces dependencies. Recognising those connections, anticipating failures and planning for recovery are just as important as designing the policy itself.

## What I'd Improve

- Enrol a test device in Intune and validate its compliance status.
- Compare expected outcomes against actual sign-in logs.
- Test emergency access and session controls before enforcement.
- Validate the policy through a controlled pilot.

<BR>

[Back to IAM Lab Portfolio](../)
