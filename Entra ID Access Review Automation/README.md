# Entra ID Access Review Automation

**Lab Environment:** `Microsoft Entra ID (P2)` · `PowerShell` · `Microsoft Graph`

I built a read-only PowerShell script to collect evidence for recurring access reviews in Microsoft Entra ID. It checks account activity, group ownership, administrative roles and the job details reviewers need to assess access.

[PowerShell script](./Entra-Access-Review.ps1) · [CSV reports](./Reports/) · [How the automation works](#how-the-automation-works)

## Results at a Glance

On 12 December 2026, I ran the script against seven enabled lab accounts. It found **two permanent Global Administrator assignments** and **two groups without owners**. No account met the 90-day inactivity threshold.

## 1. Access Review Process Design

Designed a risk-based user access review process covering review frequency, accountability, certification decisions and remediation requirements.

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
| Confirmed terminated employee | At the effective termination time. Immediately if discovered afterwards. | Disable account, revoke sessions and investigate post-termination activity. |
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

### Review Workflow

![Read-only PowerShell checks produce four CSV reports for reviewers to certify, revoke or escalate access.](./Diagrams/workflow.png)

## 2. Worked Example: Findings and Recommendations

| Evidence | My assessment | Recommended next step |
|---|---|---|
| [Administrative roles](./Reports/administrative-roles.csv) | Anita Rose and IAM Admin both held Global Administrator permanently. I’d review these assignments first. | Review the tasks performed through each admin account. Test whether narrower or time-limited roles cover routine work, and verify emergency access before removing permanent Global Administrator assignments. |
| [Group access](./Reports/group-access.csv) | Neither HR-Admins nor Finance-Readers had an assigned owner to confirm membership. | Ask HR and Finance to nominate owners, then have each owner review the named members. |
| [Access alignment](./Reports/access-alignment.csv) | Missing job details left me unable to confirm whether access matched responsibilities. | Check employee details with HR and line managers. For dedicated admin accounts, record the accountable person and the purpose of the account. |
| [Account activity](./Reports/account-activity.csv) | Five blank sign-in dates warranted a check on account age. None justified a stale account flag. | Confirm expected start dates and follow up if the accounts remain unused. |

### Proposed Keep or Remove decisions

| Account | Access reviewed | Proposed decision | Why |
| --- | --- | --- | --- |
| Anita Rose (external account) | Permanent Global Administrator | **Remove the role assignment** after creating and testing two dedicated cloud-only emergency access accounts and verifying routine admin access. | The external account depends on an outside identity for sign-in. The new emergency accounts will provide independent recovery access. |
| IAM Admin | Permanent Global Administrator | **Keep temporarily** while testing narrower roles for routine administration. Remove permanent Global Administrator once the required tasks and both recovery accounts have been tested. | This account is used for routine admin work. Testing the replacement roles first avoids interrupting that work. |

The two planned emergency access accounts will retain permanent Global Administrator and be reserved for recovery. The inactivity check flagged no accounts.

**Review status** · I ran the lab review and recorded my proposed decisions. These decisions are based on the reports from that run. The read-only script made no access changes.

### How I’d verify changes

After any approved changes are made, I’d rerun the script and compare the new reports with the original. I’d confirm that the old Global Administrator assignments are gone, the two emergency accounts hold the role and routine admin tasks still work. I’d retain the before-and-after reports and the test results.

## 3. Access Review Automation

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
| [![CSV exports](./Screenshots/07-csv-report-generation.webp)](./Screenshots/07-csv-report-generation.webp) | **CSV exports**<br><br>I listed the files in the output folder to confirm that each check produced its own CSV. The links below open the reports from this run. |

## What I Learned

My initial plan was to reuse the inactive account report I developed in Week 4. However, that script was designed for on-premises Active Directory, while this review takes place in Microsoft Entra ID.

I could manually export the identity data from Entra ID and analyse it using PowerShell. For a small lab like mine, that would be perfectly reasonable. But what if I were reviewing access for thousands of employees every month?

I decided to adapt my existing reporting logic using Microsoft Graph PowerShell so the data can be collected directly from Entra ID.

This helped me understand the importance of choosing tools based on the environment, the size of the organisation and how often a task needs to be performed.

## What I'd Improve

I’d add owner names and stable account IDs to the reports so reviewers can track changes even when display names change. I’d also report role assignments that don’t match a user, since the current script skips them.

---

[Back to IAM Lab Portfolio](../README.md)
