# PowerShell Identity Lifecycle Automation

**Lab Environment:** `Windows Server 2022` · `Active Directory` · `Windows PowerShell 5.1` · `Oracle VirtualBox`

<BR>

Building on my [Active Directory Lab](../Active%20Directory%20Lab/), I wrote four PowerShell scripts that automate the joiner, mover and leaver (JML) lifecycle and report inactive accounts for access reviews.

I tested all four scripts in my `iamstudio.test` domain. The joiner, mover and leaver scripts generate CSV audit logs, while the inactive account script exports a CSV report for access reviews.

<BR>

![Identity lifecycle automation workflow](Diagrams/identity-lifecycle-workflow.png)

<BR>

## Results at a Glance

| Script | What it does | What I tested |
|--|--|--|
| [joiner.ps1](joiner.ps1) | Creates new starters from an HR CSV in the correct OU and adds them to the approved security group | 4 accounts created; 4 existing accounts skipped; an invalid role and a short password rejected |
| [mover.ps1](mover.ps1) | Moves an employee to a new role and removes access from the old one | Ethan Reed moved from Finance to IT; old access removed, new access verified |
| [leaver.ps1](leaver.ps1) | Disables the account, removes its direct group memberships and moves it to a Disabled OU | Sophia King offboarded; account kept, not deleted |
| [inactive-accounts.ps1](inactive-accounts.ps1) | Reports enabled accounts meeting the 90-day inactivity threshold without modifying Active Directory | 17 accounts scanned; CSV report verified |

<BR>

## How I Approached It

The joiner, mover and leaver scripts make changes to Active Directory, so I built safeguards into all three:

- **Preview first.** All three scripts support `-WhatIf`, which I used to see the planned changes before making any live changes.
- **Check the results.** The scripts verify account changes and group memberships at key stages.
- **Handle failures safely.** Incomplete operations are flagged for manual review, and previous access is not automatically restored.
- **Keep a record.** Live runs record their outcomes in a CSV audit log. The mover and leaver scripts also record the original account state before making changes.

<br>

The joiner and mover only grant access through this approved mapping of department and job title to security group:

| Department | Job Title | Security Group |
|--|--|--|
| Finance | Finance Analyst | Finance-Readers |
| HR | HR Administrator | HR-Admins |
| IT | IT Helpdesk Technician | IT-Helpdesk |
| Marketing | Marketing Editor | Marketing-Editors |

The reporting script works differently. It is read only, so it makes no changes, has no preview mode and writes no audit log. It exports a CSV report for manual review.

<BR>

## 1. Joiner

The script reads new starters from a simulated HR CSV, creates each account in the correct OU and adds it to the approved security group. Accounts start disabled and are only enabled after the password is set and the OU, attributes and group membership are verified. I entered temporary passwords at a secure prompt, so none were stored in the script, CSV or log.

```powershell
.\joiner.ps1 -CsvPath .\test-starters.csv
```

![Successful account provisioning](screenshots/02-joiner-success.png)

<details>
<summary><b>Test Results (Click to view)</b></summary>

<br>

| Test | Result |
|--|--|
| [CSV validation](screenshots/01-csv-validation.png) | Input records checked |
| [Account provisioning](screenshots/02-joiner-success.png) | Four accounts created successfully |
| [Account verification](screenshots/03-joiner-account-verification.png) | Correct OUs, departments and job titles |
| [Duplicate prevention](screenshots/04-duplicate-prevention.png) | Four existing accounts skipped |
| [Invalid role](screenshots/05-invalid-role-rejection.png) | Unapproved access request rejected |
| [Password validation](screenshots/06-password-policy-rejection.png) | Short password rejected |
| [Dry-run mode](screenshots/07-whatif-preview.png) | No AD changes made |
| [Audit logging](screenshots/08-audit-log-verification.png) | Ten audit records captured |

</details>

<BR>

## 2. Mover

When someone changes role, their identity stays the same but their access must change. The main risk is **privilege creep**, where people keep permissions from old roles. I designed the script to remove the old role group before granting the new one, with the aim of preserving unrelated direct group memberships.

```powershell
.\mover.ps1 -Username ethan.reed -NewDepartment IT -NewJobTitle "IT Helpdesk Technician" -Confirm
```

| Attribute | Before | After |
|--|--|--|
| Department | Finance | IT |
| Job Title | Finance Analyst | IT Helpdesk Technician |
| OU | Finance | IT |
| Security Group | Finance-Readers | IT-Helpdesk |
| Account Status | Enabled | Enabled |

![Successful role transition](screenshots/15-mover-success.png)

**What went wrong:** on my first run, the script removed Finance-Readers but its check still reported the old access. An independent query showed the membership was gone. Instead of bypassing the check, I changed it to query live directory membership, including nested groups, and the next run completed correctly.

<details>
<summary><b>Test Results (Click to view)</b></summary>

<br>

| Test | Result |
|--|--|
| [Dry-run preview](screenshots/14-mover-whatif-preview.png) | No AD changes made |
| [Verification issue](screenshots/19-mover-verification-issue.png) | New access withheld pending verification |
| [Successful retry](screenshots/15-mover-success.png) | Role change completed |
| [Account verification](screenshots/16-mover-account-verification.png) | New role, OU and group verified |
| [Repeat execution](screenshots/17-mover-repeat-execution.png) | Account left unchanged |
| [Audit logging](screenshots/18-mover-audit-log-verification.png) | REVIEW, SUCCESS and SKIPPED recorded |

</details>

<BR>

## 3. Leaver

The script disables the account first, then removes its direct group memberships and moves it to a Disabled OU. The account is kept, not deleted, so it can still be audited.

```powershell
.\leaver.ps1 -Username sophia.king -Confirm
```

| Attribute | Before | After |
|--|--|--|
| Account Status | Enabled | Disabled |
| OU | Marketing | Disabled |
| Role-Based Group | Marketing-Editors | Removed |
| Primary Group | Domain Users | Domain Users |

![Successful account deprovisioning](screenshots/10-leaver-success.png)

**The risk I designed for:** offboarding the wrong account, such as an administrator or a service account, could lock out IT or break an application. Before making any change, the script checks that the account is in an approved OU and rejects accounts with indicators such as built-in account IDs, protected account flags, service principal names or privileged group memberships, including nested memberships. I have not yet tested these checks against a protected account.

<details>
<summary><b>Test Results (Click to view)</b></summary>

<br>

| Test | Result |
|--|--|
| [Dry-run preview](screenshots/09-leaver-whatif-preview.png) | No AD changes made |
| [Successful offboarding](screenshots/10-leaver-success.png) | Account disabled and direct memberships removed |
| [Account verification](screenshots/11-leaver-account-verification.png) | Disabled OU and primary group verified |
| [Repeat execution](screenshots/12-leaver-repeat-execution.png) | Account left unchanged |
| [Audit logging](screenshots/13-leaver-audit-log-verification.png) | Original account state and outcomes recorded |

</details>

<BR>

## 4. Inactive Account Report

Unused accounts that stay enabled are an easy target. The script identifies enabled accounts that meet the 90-day inactivity threshold and exports them to CSV for manual review. It checks the latest recorded logon across domain controllers, using the account creation date if no logon is recorded. It is read only and makes no changes to Active Directory. The threshold can be changed with `-InactiveDays`.

```powershell
.\inactive-accounts.ps1
.\inactive-accounts.ps1 -TestMode
```

My lab was too new for any account to reach 90 days, so I also ran a test mode with a zero-day threshold. This confirmed the report collects the right details, excludes disabled accounts and labels its output TEST.

![90-day inactive account report](screenshots/20-inactive-accounts-report.png)

<details>
<summary><b>Test results</b></summary>

<br>

| Test | Result |
|--|--|
| [90-day report](screenshots/20-inactive-accounts-report.png) | 17 enabled accounts scanned; none met the threshold |
| [Test mode](screenshots/21-inactive-accounts-test-mode.png) | 17 enabled accounts captured |
| [CSV verification](screenshots/22-inactive-accounts-csv-verification.png) | CSV exported and correctly labelled TEST |

</details>

<BR>

## Limitations and Next Steps

- **Joiner:** I still need to test failures that happen after an account is created.
- **Mover:** removing old access before granting new access can briefly leave someone unable to work if the change fails. If nested membership of an obsolete role group is detected after direct membership removal, the script can withhold new access while obsolete access remains. I plan to check for indirect membership before making changes. I also need to test a complete single run, including whether unrelated direct group memberships are kept.
- **Leaver:** disabling an account prevents new authentication once the change takes effect, but existing sessions and issued tickets may remain valid. I want to investigate this as part of full offboarding.
- **Report:** detection of genuinely inactive accounts is untested. Inactivity alone does not justify removing access, so accounts are reviewed before any action.

<BR>

## What I Learned

Moving from manual administration to automation changed how I think. I had to plan for bad input, existing accounts and operations that fail halfway through, not only the successful path.

The mover bug taught me the most. When a security check gave a wrong result, the right fix was to correct the check, not bypass it.

My biggest takeaway is that identity automation needs to be predictable, verifiable and traceable. A good script protects business operations and recognises when a person needs to step in.
