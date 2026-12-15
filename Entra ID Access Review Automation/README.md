# Entra ID Access Review Automation

**Lab Environment:** `Microsoft Entra ID (P2)` · `PowerShell` · `Microsoft Graph`

**Tenant Scope (12 December 2026):** 7 enabled accounts · 5 test users · 2 Global Administrators

I designed the review process, automated evidence collection with PowerShell and Microsoft Graph, and recorded what access to keep or remove.

[PowerShell script](./Entra-Access-Review.ps1) · [CSV reports](./Reports/) · [How the automation works](#how-the-automation-works)

<BR>


## Results at a Glance

On 12 December 2026, I ran the script against seven enabled lab accounts. It found **two permanent Global Administrator assignments (High)**, **two groups without owners (Medium)** and **missing job details for all seven accounts (Medium)**. No account met the 90-day inactivity threshold. Remediation remains pending.

<BR>

## 1. Access Review Process Design

<details>
<summary><b>Click to view the proposed review process</b></summary>

#### Review Scope

The review focuses on user access within the existing Microsoft Entra ID environment, informed by the [Week 6 Entra ID Access Assessment](../Entra%20ID%20Access%20Assessment/README.md).

- User account status and activity.
- Security group memberships.
- Administrative role assignments.
- Access alignment with current job responsibilities.
- Continued business justification for existing permissions.

Run the read-only Graph PowerShell script and retain its four dated CSV reports as the review baseline. Check account creation dates before treating blank sign-ins as stale. Service accounts, service principals and managed identities are outside this review's scope. In production, service accounts must have named accountable owners and a documented access need.

#### Review Frequency

| Review Type | Frequency |
|---|---|
| Standard user access | Every six months |
| Privileged access review | Quarterly |
| Event-driven review | Role changes, access expiry or changes in risk |

Review frequency is based on access sensitivity and potential business impact. In a production environment, the schedule would also consider regulatory requirements, data sensitivity and operational needs.

#### Review Ownership

| Role | Responsibility |
|---|---|
| Line Manager | Confirm access aligns with current job responsibilities. |
| Resource Owner | Validate business justification for access to their resources. |
| CISO or Delegated Security Owner | Certify privileged access. |
| IAM Analyst | Coordinate reviews, implement approved changes and verify outcomes. |

In a workplace, access retained outside an employee's current role requires approval from both the line manager and resource owner. Privileged access must be reviewed by an independent, authorised reviewer.

In this solo lab, I perform the reviewer and administrator roles and record my own decisions based on simulated job roles and access needs.

#### Access Decision Criteria

| Decision | Criteria |
|---|---|
| Keep / Certify | Access aligns with current responsibilities and has a confirmed justification. |
| Remove / Revoke | Access is no longer required, authorised or appropriate. |
| Escalate | Justification is unclear, ownership is unconfirmed or removal could disrupt critical operations. |

Record the specific access, decision, reason and reviewer for every flagged account. Investigate missing evidence and document any temporary retention and follow-up.

Temporary access requires documented approval and an expiry date. High-risk access with unclear justification must be prioritised for investigation before a final decision is made.

#### Remediation Deadlines

| Scenario | Deadline | Required Action |
|---|---|---|
| Confirmed terminated employee | At the effective termination time. Immediately if discovered afterwards. | Disable account, revoke sessions and investigate post-termination activity. |
| Unnecessary privileged access | Within 24 hours | Validate dependencies and alternative administrative access before revoking privileges. |
| Excessive standard user access | Within 5 working days | Remove unjustified permissions and verify the resulting access. |
| Expired temporary access | At expiry | Automatically revoke additional permissions and verify removal within 1 hour. |

These are proposed process targets. Record delays and interim safeguards. Suspected account compromise requires immediate escalation and containment, regardless of the standard deadline.

#### Evidence Retention

| Evidence | Purpose |
|---|---|
| Access inventory | Establish access before the review using the dated CSV reports. |
| Review decisions | Record decisions, justification and the reviewer. |
| Remediation records | Document changes, timestamps and responsible individuals. |
| Verification results | Compare reports after changes and test that the intended access works. |

Keep sanitised examples in this portfolio. In production, retain records for the organisation's approved legal and contractual retention period.

Records must be encrypted, access-restricted and protected against unauthorised modification. Reviewers must not be able to alter completed certification records.

</details>

<BR>


### Review Workflow

![Proposed access review process: scope, extract, review, remediate and evidence.](./Diagrams/review-process.svg)

The diagram shows the proposed process, including remediation and verification. The lab review is complete; remediation remains pending.

<BR>


## 2. Lab Review: Findings and Decisions

### Findings and Recommendations

| Finding | Severity | Why | Recommendation | Proposed owner | Status |
|---|---|---|---|---|---|
| F01 · [Two permanent Global Administrator assignments](./Reports/administrative-roles.csv) | **High** | Standing tenant-wide privileges increase the impact of account compromise. | Create and test two cloud-only emergency access accounts. Validate PIM-eligible User Administrator and Groups Administrator roles for IAM Admin before removing permanent Global Administrator from Anita Rose (external) and IAM Admin. See the [proposed F01 remediation](#proposed-f01-remediation). | CISO / Security Owner | Open |
| F02 · [Two groups without owners](./Reports/group-access.csv) | **Medium** | No assigned group owner is accountable for validating continued access. | Assign accountable owners to HR-Admins and Finance-Readers. | Resource Owner (to be identified) | Open |
| F03 · [Missing job details for all seven accounts](./Reports/access-alignment.csv) | **Medium** | Missing department, job title and manager details make access alignment harder to verify. | Document job role, duties and accountable owners; validate access against them. | HR / Line Manager | Open |

Severity reflects my assessment of the potential security impact in this lab. Open findings have not yet been remediated. Owners in the table are proposed workplace responsibilities; in this solo lab, Anita Rose (lab owner) is accountable for coordinating all three findings.

**Account activity:** [Report](./Reports/account-activity.csv). Five accounts had blank sign-in dates, but none met the 90-day inactivity threshold. Retain them based on the simulated job roles and access needs documented below.

<BR>

### Keep or Remove decisions

**Decision status:** Decisions recorded; recommended access changes not yet executed.

**Evidence date:** 12 December 2026. **Decision record completed:** 14 December 2026. **Reviewer:** Anita Rose, lab owner. Decisions use the original reports, verified group memberships and simulated business roles. Group membership is verified; the permissions granted by each group still need validation.

| Account | Access reviewed | Decision | Reason and follow-up |
|---|---|---|---|
| Alice Morgan | Account and Finance-Readers membership | **Keep** | Finance Analyst needs read access to financial reports; membership verified. |
| James Wilson | Account and Finance-Readers membership | **Keep** | Accounts Assistant needs read access to invoice and payment records; membership verified. |
| Sarah Mitchell | Account and Finance-Readers membership | **Keep** | Finance Manager needs read access to budgets and expenditure reports; membership verified. |
| Emma Clarke | Account and HR-Admins membership | **Keep** | HR Officer needs access to maintain employee records; membership verified. |
| Olivia Brown | Account and HR-Admins membership | **Keep** | HR Administrator needs access to manage onboarding and employee records; membership verified. |
| Anita Rose (external account) | Permanent Global Administrator assignment | **Remove role; retain account** | Routine administration is moving to the dedicated IAM Admin account. Removal is pending replacement-access and recovery checks. |
| IAM Admin | Account and permanent Global Administrator assignment | **Keep account; remove permanent Global Administrator after testing** | Routine admin work remains necessary. Retain current privileges until the proposed PIM roles and emergency recovery access have been tested. |

<BR>

All seven accounts flagged for missing job details now have a recorded decision. The five new test accounts were under 90 days old at the evidence date; blank sign-in dates alone did not justify removal. Simulated job roles are documented here, but F03 remains open until the missing job title, department and manager attributes are populated as appropriate in Entra ID and verified by rerunning the report. F02 remains open until group owners are assigned and verified. A group name alone does not prove privileged access. HR-Admins membership was verified, but its role assignments and resource permissions were outside the scope of this review.

**Review status:** Review complete. Remediation pending. The read-only script made no access changes.

<BR>

### Proposed F01 Remediation

**Status:** Proposed; not implemented.

**Remediation exception (14 December 2026):** F01 exceeds the proposed 24-hour target measured from the 12 December review. Existing privileges are temporarily retained to prevent administrative lockout until replacement access is tested. The security risk remains open; removal and verification must follow as soon as replacement access is confirmed.

| Metric | Review baseline (12 December 2026) | Proposed state |
|---|---:|---:|
| Enabled accounts | 7 | 9 |
| Permanent Global Administrators | 2 | 2 |
| Dedicated emergency access accounts | 0 | 2 |
| Permanent Global Administrators for routine administration | 2 | 0 |

<BR>

- **Emergency access:** Two cloud-only accounts with permanent Global Administrator roles, phishing-resistant authentication (FIDO2 security keys or certificates), membership in a dedicated `EmergencyAccess` security group excluded from Conditional Access policies that could block or restrict sign-in, sign-in alerts and validation at least every 90 days.
- **Routine administration:** Confirm IAM Admin's duties before assigning PIM-eligible User Administrator and Groups Administrator roles. Require MFA, justification and a maximum activation duration of one hour. No approval requirement on activation in this solo lab because no independent approver is available. Use independent approval in production where appropriate and retain tested emergency access.
- **Recovery and role management:** An existing authorised administrator must configure and test replacement access first. Verify IAM Admin's sign-in, role activation and required tasks, and test both emergency accounts before removing permanent Global Administrator from the existing accounts. Plan ongoing role management through an authorised Privileged Role Administrator, not routine use of emergency accounts.

**Microsoft Learn references:** [Emergency access accounts](https://learn.microsoft.com/en-us/entra/identity/role-based-access-control/security-emergency-access) · [PIM deployment guidance](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-deployment-plan) · [PIM role settings](https://learn.microsoft.com/en-us/entra/id-governance/privileged-identity-management/pim-how-to-change-default-settings).

<BR>

## 3. Access Review Automation

### The Thinking Behind the Script

Every check must have a reason to exist. Before writing the script, I defined the questions I wanted it to help answer.

| Review Check | Security Question | Risk |
|---|---|---|
| Account status and activity | Is this account still needed? | Unnecessary accounts remain available for misuse. |
| Security group memberships and ownership | Who has access, and who is accountable for it? | Access may remain without proper oversight. |
| Administrative role assignments | Does this person need this level of privilege all the time? | Permanent privileges increase the impact of account compromise. |
| Access alignment with current job responsibilities | Does this person's access reflect the work they actually do? | Inappropriate access may go unnoticed when identity information is missing or outdated. |


<BR>

### How the Automation Works

![Automation architecture: Entra ID, Microsoft Graph, PowerShell checks, CSV reports and human review.](./Diagrams/workflow.png)

I tested each check separately before running the [full script](./Entra-Access-Review.ps1). Select any screenshot to see it at full size.

| PowerShell evidence | What I checked |
|---|---|
| [![Microsoft Graph permissions](./Screenshots/01-graph-permissions.webp)](./Screenshots/01-graph-permissions.webp) | **Microsoft Graph permissions**<br><br>I verified the read-only Microsoft Graph scopes before running the script: `User.Read.All`, `GroupMember.Read.All`, `AuditLog.Read.All` and `RoleManagement.Read.Directory`. The session also included `openid`, `profile` and `email` for sign-in and identity information. |
| [![Account activity](./Screenshots/02-account-activity-review.webp)](./Screenshots/02-account-activity-review.webp) | **Account activity**<br><br>Five accounts had no recorded successful sign-in. All five were less than 90 days old, so the script labelled them as new. The other two showed recent activity. |
| [![Group membership and ownership](./Screenshots/03-group-membership-ownership-review.webp)](./Screenshots/03-group-membership-ownership-review.webp) | **Group membership and ownership**<br><br>HR-Admins had two direct user members and Finance-Readers had three. Both groups had zero recorded owners. Who could confirm that those five people still needed access? |
| [![Administrative roles](./Screenshots/04-administrative-role-review.webp)](./Screenshots/04-administrative-role-review.webp) | **Administrative roles**<br><br>The script distinguishes eligible roles from active assignments with or without an expiry date. Both Global Administrator assignments were active with no expiry date. This check only covers assignments matched to users. |
| [![Job details](./Screenshots/05-access-alignment-review.webp)](./Screenshots/05-access-alignment-review.webp) | **Job details**<br><br>All seven accounts lacked a department, job title and manager. The script checks whether that information is available. A reviewer still has to compare access with actual duties. |
| [![Full script run](./Screenshots/06-complete-access-review-report.webp)](./Screenshots/06-complete-access-review-report.webp) | **Full script run**<br><br>I ran all four checks together. The script displayed the results and saved the reports in a timestamped folder. It made no changes to Entra ID. |
| [![CSV exports](./Screenshots/07-csv-report-generation.webp)](./Screenshots/07-csv-report-generation.webp) | **CSV exports**<br><br>I listed the files in the output folder to confirm that each check produced its own CSV. The links below open the reports from this run. |

<BR>


## What I Learned

This project changed the way I think about access reviews.

Collecting evidence is relatively easy. Making a defensible access decision is much harder. Knowing who has access is only the starting point. What can they actually do with that access? Why do they need it? And what could happen if I remove it?

That last question made me reconsider my own remediation process. I'd set a 24-hour deadline for removing unnecessary privileged access, but doing so before testing alternative access could lock me out of my tenant. I had to weigh the risk of keeping access against the risk of removing it and document why the exception was necessary.

I found myself questioning my review frequency too. I initially planned monthly reviews for privileged accounts and quarterly reviews for standard users. After reading [Microsoft's guidance](https://learn.microsoft.com/en-us/entra/id-governance/deploy-access-reviews), I realised that reviewing access too frequently could reduce the quality of decisions. I revised my schedule to quarterly and six-monthly reviews.

I'm learning to question not only the access people have, but also the controls I design and the decisions I make.

Beyond the governance side, I really enjoyed building the automation. What surprised me most was the flexibility of Microsoft Graph combined with PowerShell. I could retrieve the data I needed, apply my own logic and turn it into structured reports.

Organising the script into individual checks was particularly satisfying. Each check has a clear purpose, making it easier to understand, troubleshoot and extend. If someone else needed to maintain the script or add another check, they could easily see where to start.

It made me appreciate the value of writing code that others can work with, not just code that works.


<BR>

## What I'd Improve

- Explore Microsoft Entra ID Governance to manage recurring access reviews, certification decisions and remediation.
- Compare reports across review cycles to identify changes in access.
- Include object IDs and group owner names to improve traceability.
- Implement the proposed remediation and verify its effectiveness.

---

[Back to IAM Lab Portfolio](../README.md)
