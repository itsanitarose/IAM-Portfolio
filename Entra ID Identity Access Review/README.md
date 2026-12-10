# Entra ID | Identity & Access Review

## Overview

A manual access review of my Microsoft Entra ID lab, assessing user accounts, group memberships, privileged access and ownership.

The objective is to determine whether existing access is justified, identify governance gaps and recommend improvements based on security risk and business need.

<BR>

## Architecture

![Access Review Workflow](./Diagrams/access-review-workflow.png)

The review compares existing access against the original lab
role design, using directory exports and portal evidence to
identify risks and recommend corrective actions.

<br>

## What This Project Demonstrates

- Reviewing user accounts and group memberships against business requirements.
- Assessing privileged access against the principle of least privilege.
- Identifying ownership and accountability gaps.
- Prioritising identity risks and recommending corrective actions.
- Documenting findings with supporting evidence.

<br>

## Review Methodology

1. Exported users, security groups and group memberships from Microsoft Entra ID.
2. Compared group memberships against the original lab role design.
3. Reviewed account activity and checked for stale accounts.
4. Assessed group purpose and ownership.
5. Reviewed privileged role assignments and emergency access arrangements.
6. Evaluated findings based on risk, severity and business impact.

<br>

## Findings Summary

| Finding | Severity | Reasoning | Evidence |
|---|---|---|---|
| Retained Global Administrator privileges on an external account | High | Compromise of the external identity could give an attacker control over the entire tenant. | [Role assignments](./screenshoots/03-global-administrator-assignments.png) |
| Absence of dedicated emergency access accounts | High | Administrative lockout could leave the organisation unable to recover access to its identity environment. | [Administrator assignments](./screenshoots/03-global-administrator-assignments.png) |
| Insufficient MFA registration coverage | Medium | Only one of seven accounts is reported as MFA-capable, leaving gaps in authentication readiness. MFA enforcement remains unverified. | [MFA status](./screenshoots/07-mfa-registration-status.png), [Registration details](./screenshoots/08-user-mfa-registration-details.png) |
| Ownerless security groups | Medium | Without an accountable owner, unnecessary or inappropriate access may remain undetected. | [Finance-Readers](./screenshoots/01-finance-readers-no-owners.png), [HR-Admins](./screenshoots/02-hr-admins-no-owners.png) |


## Recommendations

| Finding | Recommendation |
|---|---|
| External Global Administrator | Remove permanent administrative privileges once alternative administrative and emergency access has been validated. |
| No dedicated emergency access accounts | Create two dedicated cloud-only emergency accounts, secure them and test recovery access. |
| Insufficient MFA registration | Complete MFA registration for employee accounts and verify policy enforcement. |
| Ownerless security groups | Assign appropriate business owners to Finance-Readers and HR-Admins. |

<BR>

## Summary for the IT Manager

**Findings:** The review identified four access governance risks: permanent Global Administrator privileges retained by an external account, no dedicated emergency access accounts, insufficient MFA registration and two security groups without owners. No stale accounts or excessive group memberships were identified within the review scope.

**Priority actions:** Establish and test two dedicated emergency access accounts before removing unnecessary administrative privileges from the external account.

**Recommendations:** Complete employee MFA registration, verify MFA enforcement and assign business owners to both security groups.

The review was limited to assessment and recommendations. No remediation has been performed at this stage.


## What I Learned

An access review goes beyond checking who belongs to which group. It requires understanding why access exists, whether it is still justified and what could happen if it is removed.

The external Global Administrator account highlighted the importance of sequencing remediation. Removing excessive privileges without first validating alternative administrative and emergency access could introduce another security risk.

I also learned that MFA registration does not necessarily mean MFA is being enforced.

<br>

## What I'd Improve

- Automate evidence collection using PowerShell and Microsoft Graph.
- Establish a repeatable access review process with clear ownership and review frequency.
- Implement the recommended controls and validate their effectiveness.
- Compare the environment before and after remediation to measure the improvement.
