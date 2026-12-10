# Active Directory Identity Management Lab

## Overview

I built an organisational identity environment using Windows Server 2022 and Active Directory to manage employee accounts, structure access around business roles and apply domain security policies.

The lab simulates an organisation with four departments: Finance, HR, IT and Marketing. It serves as the foundation for my PowerShell identity lifecycle automation project.

## Architecture

![Active Directory structure](Diagrams/active-directory-structure.png)

The diagram represents the initial directory structure, security groups and ten lab users. Security groups represent intended access roles; permissions to actual business applications and files are outside the scope of this lab.

## Lab Environment

- **Virtualisation:** Oracle VirtualBox
- **Operating system:** Windows Server 2022
- **Directory services:** Active Directory Domain Services (AD DS) and DNS
- **Domain:** `iamstudio.test`
- **Domain controller:** `IAMSTUDIO-DC01`
- **Administration:** Active Directory Users and Computers, Group Policy Management and PowerShell

## What This Project Demonstrates

- Active Directory deployment and domain administration
- Organisational unit design and identity organisation
- Role-based access control using security groups
- Domain password and account lockout policy configuration
- PowerShell-based configuration validation

## Implementation

### 1. Infrastructure Deployment

Installed Windows Server 2022 on Oracle VirtualBox, configured a static IP address and installed AD DS and DNS.

Promoted `IAMSTUDIO-DC01` to a domain controller for the `iamstudio.test` domain, creating a central environment for managing identities and security policies.

![Domain controller deployment](screenshoots/01-domain-controller-deployment.png)

<BR>

### 2. Organisational Unit Structure

Created four departmental organisational units (OUs) using Active Directory Users and Computers.

This structure simplifies account administration and supports department-specific policies and delegated administration.

![Departmental OU structure](screenshoots/02-departmental-ou-structure.png)

A dedicated Disabled OU was introduced later during the development of the leaver automation workflow.

<BR>

### 3. Role-Based Access Control (RBAC)

Created four security groups and assigned ten initial employee accounts according to their business responsibilities.

Managing access through groups makes it easier to assign, review and remove access as employees change roles.

| Department | Security Group | Intended Access |
|---|---|---|
| Finance | Finance-Readers | Finance read access |
| HR | HR-Admins | HR-related access |
| IT | IT-Helpdesk | IT support access |
| Marketing | Marketing-Editors | Marketing editing access |

#### Finance-Readers

![Finance group membership](screenshoots/03-finance-group-members.png)

<details>
<summary><b>View remaining group memberships</b></summary>

#### HR-Admins

![HR group membership](screenshoots/04-hr-group-members.png)

#### IT-Helpdesk

![IT group membership](screenshoots/05-it-group-members.png)

#### Marketing-Editors

![Marketing group membership](screenshoots/06-marketing-group-members.png)

</details>

<BR>

### 4. Naming Conventions

| Object | Convention | Example |
|---|---|---|
| User account (automated provisioning) | firstname.lastname | ethan.reed |
| Security group | Department-Role | Finance-Readers |
| Organisational unit | Department name | Finance |
| Domain controller | Environment-ServerRoleNumber | IAMSTUDIO-DC01 |

Consistent naming makes identities easier to identify, supports access reviews and simplifies automation.

<BR>

### 5. Domain Security Policies

Configured domain-level password and account lockout policies using Group Policy Management.

#### Password Policy

![Password policy](screenshoots/07-password-policy.png)

| Setting | Configuration |
|---|---|
| Minimum password length | 14 characters |
| Password complexity | Enabled |
| Password history | 24 passwords |
| Minimum password age | 1 day |
| Maximum password age | 42 days |
| Reversible encryption | Disabled |

These settings were configured for lab testing and do not represent a recommended production password policy.

<BR>

#### Account Lockout Policy

![Account lockout policy](screenshoots/08-account-lockout-policy.png)

| Setting | Configuration |
|---|---|
| Lockout threshold | 10 invalid logon attempts |
| Lockout duration | 15 minutes |
| Reset lockout counter | 15 minutes |

<BR>

### 6. Configuration Validation

Used PowerShell to refresh Group Policy and verify the configured domain password and account lockout settings directly in Active Directory.

```powershell
gpupdate /force

Get-ADDefaultDomainPasswordPolicy
```

![Domain policy validation](screenshoots/09-domain-policy-validation.png)

The returned settings matched the intended configuration.

<BR>

## Key Results & Validation

- Deployed a domain controller for `iamstudio.test`.
- Created four departmental OUs, four security groups and ten initial employee accounts.
- Assigned users to security groups according to their business roles.
- Configured domain-level password and account lockout policies.
- Verified the configured policy settings using PowerShell.

<BR>

## What I Learned

I found setting up Active Directory quite straightforward. Most of the difficulties I experienced were with the virtual environment. Putting the theory into practice also helped me understand how Active Directory differs from Microsoft Entra ID, especially how it is structured around domains.

Doing everything manually showed me how much attention to detail identity administration requires. Having built and verified the environment, I was ready to move on to PowerShell automation.

## What I'd Improve

- Test access to actual resources using the security groups.
- Test password and lockout policy enforcement using controlled sign-in attempts.
- Review the lab's password policy against current production security guidance.

<BR>

## Related Project

### PowerShell Identity Lifecycle Automation

Building on this Active Directory environment, I developed PowerShell scripts for:

- Joiner provisioning
- Mover access changes
- Leaver deprovisioning
- Inactive account reporting

[Explore the PowerShell Identity Lifecycle Automation project](../PowerShell%20Identity%20Lifecycle%20Automation/)
