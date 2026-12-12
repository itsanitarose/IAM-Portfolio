# Entra ID Access Review Process & Automation

**Lab Environment:** `Microsoft Entra ID (P2)` · `PowerShell` · `Microsoft Graph`

## Security Objective

Building on my previous Entra ID access review, this project aims to establish a repeatable access review process supported by PowerShell and Microsoft Graph automation.

The objectives are to:

- Define what gets reviewed, how often and by whom.
- Automate the collection of identity and access data.
- Identify and flag potential access risks.
- Assess whether existing access remains appropriate and justified.
- Verify remediation outcomes and maintain audit evidence.

<br>

## Architecture

```mermaid
flowchart LR
    A["Process Design"] --> B["Collect & Flag"]
    B --> C["Review & Decide"]
    C --> D["Remediate & Verify"]
    D --> E["Retain Evidence"]
```

<br>

## Results at a Glance

| Activity | Outcome |
|---|---|
| Access review process design | Review scope, frequency, ownership, decision criteria and remediation deadlines defined |
| Access review automation | Four review checks defined; script development and testing pending |
| Access review execution | Pending |

<br>

## 1. Access Review Process Design

Designed a risk-based user access review process covering review frequency, accountability, certification decisions and remediation requirements.

<details>
<summary><b>View Process Design (Click to view)</b></summary>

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

## 2. Access Review Automation

### The Thinking Behind the Script

Every check must have a reason to exist. Before writing the script, I defined the questions I wanted it to help answer.

| Review Check | Security Question | Risk |
|---|---|---|
| Account status and activity | Is this account still needed? | Unnecessary accounts remain available for misuse. |
| Security group memberships and ownership | Who has access, and who is accountable for it? | Access may remain without proper oversight. |
| Administrative role assignments | Does this person need this level of privilege all the time? | Permanent privileges increase the impact of account compromise. |
| Access alignment with current job responsibilities | Does this person's access reflect the work they actually do? | Inappropriate access may go unnoticed when identity information is missing or outdated. |

### Automated Review Checks

| Review Check | What the Script Will Flag |
|---|---|
| Account status and activity | Potentially stale enabled accounts using a 90-day inactivity threshold, with account age considered when no successful sign-in is recorded. |
| Security group memberships and ownership | Security groups without assigned owners. |
| Administrative role assignments | Permanent active administrative role assignments. |
| Access alignment with current job responsibilities | Missing department, job title or manager information. |

The script will also collect group memberships and role assignments to support manual review of existing access.

It will collect data directly from Entra ID using Microsoft Graph PowerShell and export CSV reports. It will be read-only. If the script cannot retrieve the required data, it reports an error rather than marking the check as passed.

The script flags potential risks. It doesn't decide whether to remove access. That requires human judgment, an understanding of the user's role, business needs and the consequences of removing access.

### Script & Testing

**Planned script:** `entra-access-review.ps1`

Script development, test results and generated reports are pending.

<br>

## 3. Access Review Execution

### Review Findings & Decisions

Pending execution. Review decisions will be recorded with supporting evidence and justification.

### Remediation & Verification

Pending review decisions. Only approved changes will be made and their outcomes verified.

### Supporting Evidence

| Evidence | What it demonstrates |
|---|---|
| Access inventories and risk reports | Access at the time of review and potential risks |
| Review decision record | Decisions, reasons and reviewer approval |
| Remediation and verification records | Approved changes and their verified outcomes |

These are planned evidence types, not completed deliverables. Organisational reviewer responsibilities will be simulated in this lab.

<br>

## What I Learned

My initial plan was to reuse the inactive account report I developed in Week 4. However, that script was designed for on-premises Active Directory, while this review takes place in Microsoft Entra ID.

I could manually export the identity data from Entra ID and analyse it using PowerShell. For a small lab like mine, that would be perfectly reasonable. But what if I were reviewing access for thousands of employees every month?

I decided to adapt my existing reporting logic using Microsoft Graph PowerShell so the data can be collected directly from Entra ID.

This helped me understand the importance of choosing tools based on the environment, the size of the organisation and how often a task needs to be performed.

## What I'd Improve

To be completed after testing and review execution.

---

[Back to IAM Lab Portfolio](../README.md)
