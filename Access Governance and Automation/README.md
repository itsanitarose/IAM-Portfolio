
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

<BR>

## Development Approach

Version 1 (V1) focuses on establishing and validating the manual access review process.

Future versions will introduce automation for data collection, review reminders, approved remediation and verification to reduce operational effort and human error.

<BR>

## Implementation

### 1. Access Review Process Design

Designed a risk-based user access review process covering review frequency, accountability, certification decisions and remediation requirements.

<details>
<summary><b>🔹 Click to view</b></summary>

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

| Role | Responsibility |
|---|---|
| Line Manager | Confirm access aligns with current job responsibilities. |
| Resource Owner | Validate business justification for access to their resources. |
| CISO or Delegated Security Owner | Certify privileged access. |
| IAM Analyst | Coordinate reviews, implement approved changes and verify outcomes. |

Access retained outside an employee's current role requires approval from both the line manager and resource owner.

Self-certification is prohibited. Privileged access must be reviewed by an independent, authorised reviewer.

#### 4. Access Decision Criteria

| Decision | Criteria |
|---|---|
| Certify | Access aligns with current responsibilities and has a confirmed business justification. |
| Revoke | Access is no longer required, authorised or appropriate. |
| Escalate | Business justification is unclear, ownership is unconfirmed or removal could disrupt critical operations. |

Temporary access requires documented approval and an expiry date.

High-risk access with unclear justification must be prioritised for investigation before a final decision is made.

#### 5. Remediation Deadlines

| Scenario | Deadline | Required Action |
|---|---|---|
| Confirmed terminated employee | Immediately, within 1 hour | Disable account, revoke sessions and investigate post-termination activity. |
| Unnecessary privileged access | Within 24 hours | Validate dependencies and alternative administrative access before revoking privileges. |
| Excessive standard user access | Within 5 working days | Remove unjustified permissions and verify the resulting access. |
| Expired temporary access | At expiry | Automatically revoke additional permissions and verify removal within 1 hour. |

Remediation deadlines are risk-based. Suspected account compromise requires immediate escalation and containment, regardless of the standard deadline.

#### 6. Evidence Retention

| Evidence | Purpose |
|---|---|
| Access inventory | Establish access before the review. |
| Review decisions | Record decisions, justification and reviewer approval. |
| Remediation records | Document changes, timestamps and responsible individuals. |
| Verification results | Confirm that approved access changes were completed. |

Evidence is retained for three years, subject to applicable legal and contractual requirements.

Records must be encrypted, access-restricted and protected against unauthorised modification. Reviewers must not be able to alter completed certification records.



</details>

<br>

### 2. Identity Data Collection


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
