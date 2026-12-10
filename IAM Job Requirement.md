
# IAM Skills Matrix

This matrix maps the capabilities demonstrated across my hands-on labs and scenario-based case studies to common requirements identified in IAM Analyst job advertisements.

## Identity Infrastructure

| Capability | Evidence |
|---|---|
| Active Directory administration | [10 users, 4 OUs, 4 security groups](./Active%20Directory%20Lab/) |
| Domain controller deployment | [Windows Server and AD DS configuration](./Active%20Directory%20Lab/screenshoots/01-domain-controller-deployment.png) |
| Group Policy | [Password and account lockout policy validation](./Active%20Directory%20Lab/screenshoots/09-domain-policy-validation.png) |
| Cloud identity administration | [Microsoft Entra ID users and groups](./Entra%20ID%20Conditional%20Access%20Design/Entra%20ID%20Configuration%20Results.md) |
| Group membership management | [Finance security group membership](./Active%20Directory%20Lab/screenshoots/03-finance-group-members.png) |

## Identity Lifecycle Management

| Capability | Evidence |
|---|---|
| Account provisioning | [Joiner script](./PowerShell%20Identity%20Lifecycle%20Automation/joiner.ps1) · [Test results](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/02-joiner-success.png) |
| Role transitions | [Mover script](./PowerShell%20Identity%20Lifecycle%20Automation/mover.ps1) · [Access verification](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/16-mover-account-verification.png) |
| Deprovisioning | [Leaver script](./PowerShell%20Identity%20Lifecycle%20Automation/leaver.ps1) · [Offboarding verification](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/11-leaver-account-verification.png) |
| Entitlement management | [Approved role mappings](./PowerShell%20Identity%20Lifecycle%20Automation/#role-based-access) |
| Inactive account reporting | [Reporting script](./PowerShell%20Identity%20Lifecycle%20Automation/inactive-accounts.ps1) · [Report validation](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/20-inactive-accounts-report.png) |

## Access Management

| Capability | Evidence |
|---|---|
| Conditional Access | [CA001 report-only configuration](./Entra%20ID%20Conditional%20Access%20Design/screenshots/07-CA001-Report-Only.png) |
| MFA controls | [Grant control configuration](./Entra%20ID%20Conditional%20Access%20Design/screenshots/10-CA001-Grant-Controls.png) |
| MFA recovery and identity verification | [Verification methods case study](https://github.com/itsanitarose/Social-Engineering-MFA-Recovery/blob/main/document/04.%20Identity%20Verification%20Methods.md) |
| Device-based access | [MFA and device compliance requirements](./Entra%20ID%20Conditional%20Access%20Design/screenshots/10b-CA001-Grant-AND-Logic.png) |
| Session management | [Session control configuration](./Entra%20ID%20Conditional%20Access%20Design/screenshots/11-CA001-Session-Controls.png) |
| SAML SSO | [Configuration findings and root causes case study](https://github.com/itsanitarose/SAML-SSO-Troubleshooting/blob/main/Document/02.%20Findings%20%26%20Root%20Causes.md) |
| OAuth application permissions | [Application access decisions case study](https://github.com/itsanitarose/Third-Party-App-Review/blob/main/Documents/03.%20Application%20Access%20Decisions.md) |

## Identity Governance & Administration (IGA)

| Capability | Evidence |
|---|---|
| RBAC | [Lab role mappings](./PowerShell%20Identity%20Lifecycle%20Automation/#role-based-access) · [RBAC design case study](https://github.com/itsanitarose/Permission-Sprawl-RBAC/blob/main/Document/02.%20RBAC%20Design.md) |
| Least privilege | [Role-based permission design case study](https://github.com/itsanitarose/Permission-Sprawl-RBAC/blob/main/Document/02.%20RBAC%20Design.md) |
| Separation of duties (SoD) | [Conflicting permissions and recommended controls case study](https://github.com/itsanitarose/RBAC-Role-Redesign/blob/main/Document/04.%20Segregation%20of%20Duties.md) |
| Access reviews | [7 identities and 2 security groups reviewed](./Entra%20ID%20Identity%20Access%20Review/) |
| Access auditing | [Directory exports](./Entra%20ID%20Identity%20Access%20Review/Exports/) · [User access review case study](https://github.com/itsanitarose/Access-Review/blob/main/Documents/02.%20Findings%20%26%20Recommendations.md) |
| Privileged access assessment | [Global Administrator role assignments](./Entra%20ID%20Identity%20Access%20Review/screenshoots/03-global-administrator-assignments.png) |
| Risk assessment | [4 security findings](./Entra%20ID%20Identity%20Access%20Review/#findings-summary) |
| Access certification | [In progress](./Access%20Governance%20and%20Automation/) |
| Remediation planning | [Prioritised recommendations](./Entra%20ID%20Identity%20Access%20Review/#recommendations) |

## IAM Automation

| Capability | Evidence |
|---|---|
| PowerShell scripting | [Four tested identity management scripts](./PowerShell%20Identity%20Lifecycle%20Automation/#lifecycle-workflows) |
| Input validation | [CSV validation](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/01-csv-validation.png) |
| Approved access enforcement | [Invalid role rejection](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/05-invalid-role-rejection.png) |
| Repeat-safe execution | [Duplicate prevention](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/04-duplicate-prevention.png) · [Mover repeat execution](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/17-mover-repeat-execution.png) |
| Change simulation | [-WhatIf preview](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/07-whatif-preview.png) |
| Error handling | [Mover verification issue](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/19-mover-verification-issue.png) |
| Audit reporting | [Audit log verification](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/08-audit-log-verification.png) |
| CSV reporting | [Report export verification](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/22-inactive-accounts-csv-verification.png) |
| Microsoft Graph automation | In progress |

## IAM Operations

| Capability | Evidence |
|---|---|
| Troubleshooting | [Mover verification issue and resolution](./PowerShell%20Identity%20Lifecycle%20Automation/#2-mover-automation) |
| Root-cause investigation | [SAML configuration discrepancies case study](https://github.com/itsanitarose/SAML-SSO-Troubleshooting/blob/main/Document/02.%20Findings%20%26%20Root%20Causes.md) |
| Access validation | [Account and group membership verification](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/16-mover-account-verification.png) |
| Sign-in investigation | [Sign-in event triage case study](https://github.com/itsanitarose/Sign-in-Triage-Policy-Design/blob/main/Documents/02.%20Event%20Triage.md) |
| Consent phishing response | [DocuSharePro response plan case study](https://github.com/itsanitarose/Third-Party-App-Review/blob/main/Documents/04.%20DocuSharePro%20Response.md) |
| Technical documentation | [Identity lifecycle architecture](./PowerShell%20Identity%20Lifecycle%20Automation/Diagrams/identity-lifecycle-workflow.png) |
| Audit evidence | [Access review exports](./Entra%20ID%20Identity%20Access%20Review/Exports/) · [Automation audit logs](./PowerShell%20Identity%20Lifecycle%20Automation/screenshots/18-mover-audit-log-verification.png) |

## Non-Human Identity Security

| Capability | Evidence |
|---|---|
| AI agent identity security | [SupportBot permission review case study](https://github.com/itsanitarose/AI-Agent-Security-Review/blob/main/Document/02.%20Permission%20Review.md) |
| Application permission assessment | [Application access decisions case study](https://github.com/itsanitarose/Third-Party-App-Review/blob/main/Documents/03.%20Application%20Access%20Decisions.md) |
| Identity ownership assessment | [SupportBot governance findings case study](https://github.com/itsanitarose/AI-Agent-Security-Review/blob/main/Document/03.%20Identity%20Governance%20Findings.md) |
| Credential risk assessment | [API token and credential governance case study](https://github.com/itsanitarose/AI-Agent-Security-Review/blob/main/Document/03.%20Identity%20Governance%20Findings.md) |
| Service account lifecycle | Planned |
| Application identity inventory | Planned lab implementation |
| Orphaned service account identification | Planned |
| Service account remediation | Planned |

## Further Development

- SailPoint
- AWS IAM
- Python
- Attribute-Based Access Control (ABAC)
- Access packages
- Application onboarding
- Privileged Access Management (PAM)

---

[Back to IAM Lab Portfolio](./README.md) · [Explore IAM Case Studies](https://github.com/itsanitarose/IAM-Case-Studies)
