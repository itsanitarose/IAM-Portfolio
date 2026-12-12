# Entra ID Access Review Automation

**Lab Environment:** `Microsoft Entra ID (P2)` · `PowerShell` · `Microsoft Graph`

I designed a recurring access review for Microsoft Entra ID and tested it against seven enabled lab accounts. I used PowerShell to gather evidence, then assessed which permissions I could justify.

[My review decisions](#my-review-decisions) · [PowerShell script](./Entra-Access-Review.ps1) · [CSV reports](./Reports/) · [How the automation works](#how-the-automation-works)

## My Review Decisions

**12 December 2026 · Simulated lab review · Anita Rose**

### Worked example | Revoke a permanent role

The [role report](./Reports/administrative-roles.csv) showed two permanent Global Administrator assignments. One belonged to my personal account, Anita Rose. The other belonged to the dedicated IAM Admin account.

**My decision is to revoke Global Administrator from my personal account.** I found no documented reason to keep that level of access on the account I use for everyday work. The account itself stays enabled.

I cannot approve my own privileged access. Before removing the role, I would obtain independent approval and test alternative administrative access. I would then rerun the report, check that the assignment had disappeared and retain both exports with the approval and change record.

### Other decisions from the same review

| Access reviewed | My decision | Reason and follow-up |
|---|---|---|
| [IAM Admin](./Reports/administrative-roles.csv) | Escalate | A dedicated admin account still needs a reason for permanent Global Administrator access. I would document the tasks and seek an independent assessment of whether a narrower or time-limited role would cover them. |
| [HR-Admins and Finance-Readers](./Reports/group-access.csv) | Escalate all five memberships | Neither group had an owner. All seven accounts lacked [job and manager details](./Reports/access-alignment.csv). I would obtain named owners and confirm each member’s duties before certifying access. |
| [Five new accounts](./Reports/account-activity.csv) | Keep enabled for this inactivity check | All five were under 90 days old. A blank sign-in date alone did not justify disabling them. I would confirm expected start dates and check activity again at the threshold. This decision does not certify their group memberships. |

**Status** · These are lab decisions. No approvals, access changes or remediation checks took place in Entra ID.

## Review Process

![Read-only PowerShell checks produce four CSV reports for reviewers to certify, revoke or escalate access.](./Diagrams/workflow.png)

<br>

## 1. Access Review Process Design

I split the review into five stages. I define the scope, extract the data, review access, carry out approved remediation and retain evidence. The diagram shows where automation fits into that process.

<details>
<summary><b>View the proposed review process</b></summary>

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

### How the Automation Works

I tested each check separately before running the [full script](./Entra-Access-Review.ps1). Select any screenshot to see it at full size.

| PowerShell evidence | What I checked |
|---|---|
| [![Microsoft Graph permissions](./Screenshots/01-graph-permissions.webp)](./Screenshots/01-graph-permissions.webp) | **Microsoft Graph permissions**<br><br>I checked the session permissions before running the script. The read permissions cover users, group membership, audit logs and directory roles. |
| [![Account activity](./Screenshots/02-account-activity-review.webp)](./Screenshots/02-account-activity-review.webp) | **Account activity**<br><br>Five accounts had no recorded successful sign-in. All five were less than 90 days old, so the script labelled them as new. The other two showed recent activity. |
| [![Group membership and ownership](./Screenshots/03-group-membership-ownership-review.webp)](./Screenshots/03-group-membership-ownership-review.webp) | **Group membership and ownership**<br><br>HR-Admins had two direct user members and Finance-Readers had three. Both groups had zero recorded owners. Who could confirm that those five people still needed access? |
| [![Administrative roles](./Screenshots/04-administrative-role-review.webp)](./Screenshots/04-administrative-role-review.webp) | **Administrative roles**<br><br>The script distinguishes eligible roles from active assignments with or without an expiry date. Both Global Administrator assignments were active with no expiry date. This check only covers assignments matched to users. |
| [![Job details](./Screenshots/05-access-alignment-review.webp)](./Screenshots/05-access-alignment-review.webp) | **Job details**<br><br>All seven accounts lacked a department, job title and manager. The script checks whether that information is available. A reviewer still has to compare access with actual duties. |
| [![Full script run](./Screenshots/06-complete-access-review-report.webp)](./Screenshots/06-complete-access-review-report.webp) | **Full script run**<br><br>I ran all four checks together. The script displayed the results and saved the reports in a timestamped folder. It made no changes to Entra ID. |
| [![CSV exports](./Screenshots/07-csv-report-generation.webp)](./Screenshots/07-csv-report-generation.webp) | **CSV exports**<br><br>I listed the files in the output folder to confirm that each check produced its own CSV. I used those reports to make the decisions above. |

## What I Learned

My initial plan was to reuse the inactive account report I developed in Week 4. However, that script was designed for on-premises Active Directory, while this review takes place in Microsoft Entra ID.

I could manually export the identity data from Entra ID and analyse it using PowerShell. For a small lab like mine, that would be perfectly reasonable. But what if I were reviewing access for thousands of employees every month?

I decided to adapt my existing reporting logic using Microsoft Graph PowerShell so the data can be collected directly from Entra ID.

This helped me understand the importance of choosing tools based on the environment, the size of the organisation and how often a task needs to be performed.

## What I'd Improve

I’d add owner names and stable account IDs to the reports so reviewers can track changes even when display names change. I’d also report role assignments that don’t match a user, since the current script skips them.

---

[Back to IAM Lab Portfolio](../README.md)
