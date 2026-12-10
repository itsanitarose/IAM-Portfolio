
# Access Governance & Automation

**Environment:** Microsoft Entra ID (P2) · PowerShell · Microsoft Graph

**Outcome:** In progress.

<br>

## Security Objective

Building on my previous Entra ID access review, this project aims to establish a repeatable access review process supported by PowerShell and Microsoft Graph automation.

The objectives are to:

- Identify excessive, outdated and unjustified access.
- Prevent privilege creep throughout the identity lifecycle.
- Establish risk-based review frequencies and clear accountability.
- Ensure access is retained or removed based on business need.
- Automate identity data collection and compliance reporting.
- Verify remediation outcomes and maintain traceable audit evidence.

<br>

## Architecture



## Implementation

### 1. Access Review Process Design

Designing a risk-based user access review process covering review frequency, accountability, certification decisions and remediation requirements.

<details>
<summary><b>Access Review Procedure (click to view)</b></summary>

#### 1. Review Scope

The review focuses on user access within the existing Microsoft Entra ID environment.

- User account status and activity.
- Security group memberships.
- Administrative role assignments.
- Access alignment with current job responsibilities.
- Continued business justification for existing permissions.

#### 2. Review Frequency

| Review Type | Frequency |
|---|---|
| Standard user access | Quarterly |
| Privileged access review | Monthly |
| Privileged access recertification | Quarterly |
| Event-driven review | Role changes, access expiry or changes in risk |

Review frequency is based on access sensitivity and potential business impact. In a production environment, the schedule would also consider regulatory requirements, data sensitivity and operational needs.

#### 3. Review Ownership

#### 4. Access Decision Criteria

#### 5. Remediation Deadlines

#### 6. Evidence Retention

</details>

<br>

### 2. Automated Identity Data Collection

### 3. Access Risk Detection

### 4. Access Review & Certification

### 5. Remediation & Verification

### 6. Compliance Reporting

## Testing & Findings

## Evidence

| Screenshot | What it demonstrates |
|---|---|

## What I Learned

## What I'd Improve

---

[Back to IAM Lab Portfolio](../README.md)
