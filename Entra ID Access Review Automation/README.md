# Entra ID Access Review Automation

**Lab Environment:** `Microsoft Entra ID (P2)` · `PowerShell` · `Microsoft Graph`

I built a read-only PowerShell script to collect evidence for recurring access reviews in Microsoft Entra ID. It checks account activity, group ownership, administrative roles and the job details reviewers need to assess access.

[PowerShell script](./Entra-Access-Review.ps1) · [CSV reports](./Reports/) · [How the automation works](#how-the-automation-works)

## Results at a Glance

On 12 December 2026, I ran the script against seven enabled lab accounts. It found **two permanent Global Administrator assignments** and **two groups without owners**. No account met the 90-day inactivity threshold.

## 1. Access Review Process

**Scope and schedule:** Review account activity, security groups, administrative roles and access purpose. Review standard access quarterly, privileged access monthly, and affected access after role changes or expiry. Investigate accounts inactive for 90 days; check creation dates before treating blank sign-ins as stale. Service principals and managed identities are outside this script's current coverage.

**Reviewer:** In this solo lab, I act as reviewer and administrator and record my own decisions. This does not demonstrate independent certification. In a workplace, managers and resource owners confirm business need, an independent authorised reviewer assesses privileged access, and IAM implements the decisions.

| Stage | Action and output |
|---|---|
| **Scope** | List accounts, groups and roles to review, the reviewer and due date. |
| **Extract** | Run the read-only Graph PowerShell script. Retain the four dated CSV reports as the review baseline. |
| **Review** | Record **Keep** or **Remove**, the specific access, reason and reviewer for every flagged account. Check account purpose, membership, activity and role duration. Investigate missing evidence; mark any temporary retention and follow-up explicitly. |
| **Remediate** | Implement removal decisions after checking dependencies and recovery access. Track unfinished changes separately from completed review decisions. |
| **Evidence** | Rerun the reports after changes, test the intended access and retain decisions, timestamps and before-and-after evidence. Close a removal only after verification. |

**Proposed removal targets:** Terminated accounts at the effective exit time, or immediately if found later; unnecessary privileges within 24 hours after validating recovery; excessive standard access within five working days; temporary access at expiry. Record delays and interim safeguards. Suspected compromise needs immediate containment.

**Evidence handling:** Keep sanitised examples in this portfolio. In production, retain access-restricted, tamper-protected records for the organisation's approved retention period. The targets above describe the proposed process, not deadlines already achieved in this lab.

### Review Workflow

![Access review process from scope and extraction to keep or remove decisions, remediation, verification and retained evidence.](./Diagrams/review-process.svg)

[Editable draw.io diagram](./Diagrams/review-process.drawio)

## 2. Worked Example: Findings and Recommendations

| Evidence | My assessment | Recommended next step |
|---|---|---|
| [Administrative roles](./Reports/administrative-roles.csv) | Anita Rose and IAM Admin both held Global Administrator permanently. I’d review these assignments first. | Review the tasks performed through each admin account. Test whether narrower or time-limited roles cover routine work, and verify emergency access before removing permanent Global Administrator assignments. |
| [Group access](./Reports/group-access.csv) | Neither HR-Admins nor Finance-Readers had an assigned owner to confirm membership. | Record accountable group owners. I confirmed the current memberships support the intended lab scenarios; directory owner assignments remain outstanding. |
| [Access alignment](./Reports/access-alignment.csv) | Missing job details left me unable to confirm whether access matched responsibilities. | Record each test account's intended purpose and group. For admin accounts, record the accountable person and administrative duties. Workplace reviews would validate these with managers and resource owners. |
| [Account activity](./Reports/account-activity.csv) | Five blank sign-in dates warranted a check on account age. None justified a stale account flag. | Retain the accounts for confirmed lab scenarios and review continued need as the lab expands. |

### Keep or Remove decisions

**Evidence date:** 12 December 2026. **Decision record completed:** 14 December 2026. **Reviewer:** Anita Rose, lab owner. Decisions combine the original reports with my confirmation that the five test accounts and their memberships remain needed for current scenarios and planned expansion.

| Account | Access reviewed | Decision | Reason and follow-up |
|---|---|---|---|
| Alice Morgan | Account and Finance-Readers membership | **Keep** | Intended Finance test account. Membership is deliberate and still needed; record its purpose and review as scenarios change. |
| James Wilson | Account and Finance-Readers membership | **Keep** | Intended Finance test account. Membership supports ongoing lab scenarios; record its purpose and review as scenarios change. |
| Sarah Mitchell | Account and Finance-Readers membership | **Keep** | Intended Finance test account retained for continued testing and expansion; record its purpose and review continued need. |
| Emma Clarke | Account and HR-Admins membership | **Keep** | Intended HR test account. Membership is deliberate and still needed; record its purpose and confirm permissions actually granted by the group. |
| Olivia Brown | Account and HR-Admins membership | **Keep** | Intended HR test account retained for continued testing and expansion; record its purpose and confirm the group's actual permissions. |
| Anita Rose (external account) | Permanent Global Administrator assignment | **Remove role; retain account** | Routine administration is moving to the dedicated IAM Admin account. Removal is pending replacement-access and recovery checks. |
| IAM Admin | Account and permanent Global Administrator assignment | **Keep account; remove permanent Global Administrator after testing** | Routine admin work remains necessary. Retain current privileges temporarily until narrower, time-limited access is tested. |

All seven accounts flagged for missing job details now have a recorded decision. The five new test accounts were under 90 days old at the evidence date; blank sign-in dates alone did not justify removal. Keeping their memberships does not resolve the missing group-owner and account-purpose documentation findings. A group name alone does not prove privileged access.

**Review status:** Review complete. Recommended access changes remain pending. The read-only script made no access changes.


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

![Automation architecture: Entra ID, Microsoft Graph, PowerShell checks, CSV reports and human review.](./Diagrams/workflow.png)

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
