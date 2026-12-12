# Entra ID Access Review Process & Automation
# Read-only identity and access reporting for human review.

$ErrorActionPreference = 'Stop'

# Verify Microsoft Graph connection
if (-not (Get-MgContext)) {
    throw 'Connect to Microsoft Graph before running this script.'
}

# Check 1: Account Status and Activity

# Collect user data
$users = Get-MgUser -All -Property Id,DisplayName,UserPrincipalName,AccountEnabled,CreatedDateTime,SignInActivity,Department,JobTitle -ErrorAction Stop

# Define inactivity threshold
$cutoff = [DateTime]::UtcNow.AddDays(-90)

# Assess account activity
$activityReport = foreach ($user in $users) {

    $lastSignIn = $user.SignInActivity.LastSuccessfulSignInDateTime

    $status = if ($null -eq $user.AccountEnabled) {
        'Review required - missing account status'
    }
    elseif (-not $user.AccountEnabled) {
        'Disabled'
    }
    elseif ($lastSignIn -and $lastSignIn -le $cutoff) {
        'Potentially stale'
    }
    elseif (-not $lastSignIn -and $null -eq $user.CreatedDateTime) {
        'Review required - missing activity data'
    }
    elseif (-not $lastSignIn -and $user.CreatedDateTime -le $cutoff) {
        'Potentially stale'
    }
    elseif (-not $lastSignIn) {
        'New account - no recorded sign-in'
    }
    else {
        'Recent activity'
    }

    [PSCustomObject]@{
        DisplayName    = $user.DisplayName
        AccountEnabled = $user.AccountEnabled
        CreatedDate    = $user.CreatedDateTime
        LastSignIn     = $lastSignIn
        ReviewStatus   = $status
    }
}

# Check 2: Security Group Memberships and Ownership

# Collect security groups
$groups = Get-MgGroup -All -Filter 'securityEnabled eq true' -ErrorAction Stop

# Assess group memberships and ownership
$groupReport = foreach ($group in $groups) {

    $owners = @(Get-MgGroupOwner -GroupId $group.Id -All -ErrorAction Stop)
    $members = @(Get-MgGroupMemberAsUser -GroupId $group.Id -All -ErrorAction Stop)

    $status = if ($owners.Count -eq 0) {
        'Ownerless group'
    }
    else {
        'Owner assigned'
    }

    [PSCustomObject]@{
        GroupName    = $group.DisplayName
        OwnerCount   = $owners.Count
        MemberCount  = $members.Count
        Members      = $members.DisplayName -join ', '
        ReviewStatus = $status
    }
}

# Check 3: Administrative Role Assignments

# Collect active and eligible role assignments
$activeRoles = @(Get-MgRoleManagementDirectoryRoleAssignmentScheduleInstance -All -ErrorAction Stop)
$eligibleRoles = @(Get-MgRoleManagementDirectoryRoleEligibilityScheduleInstance -All -ErrorAction Stop)
$roleDefinitions = Get-MgRoleManagementDirectoryRoleDefinition -All -ErrorAction Stop

# Assess administrative privileges for user principals
$roleReport = foreach ($assignment in ($activeRoles + $eligibleRoles)) {

    $user = $users | Where-Object Id -eq $assignment.PrincipalId
    $role = $roleDefinitions | Where-Object Id -eq $assignment.RoleDefinitionId

    if (-not $user) {
        continue
    }

    $status = if ($assignment -in $eligibleRoles) {
        'Eligible'
    }
    elseif ($null -eq $assignment.EndDateTime) {
        'Permanent privilege'
    }
    else {
        'Time-limited privilege'
    }

    [PSCustomObject]@{
        DisplayName  = $user.DisplayName
        RoleName     = $role.DisplayName
        ExpiryDate   = $assignment.EndDateTime
        ReviewStatus = $status
    }
}

# Check 4: Access Alignment with Job Responsibilities

# Assess identity information
$alignmentReport = foreach ($user in $users) {

    # Retrieve assigned manager
    try {
        $manager = Get-MgUserManager -UserId $user.Id -Property DisplayName -ErrorAction Stop
        $managerName = $manager.AdditionalProperties['displayName']
    }
    catch {
        if ($_.FullyQualifiedErrorId -like 'Request_ResourceNotFound*') {
            $managerName = 'Not assigned'
        }
        else {
            throw
        }
    }

    # Check for missing identity information
    $status = if (-not $user.Department -or
                  -not $user.JobTitle -or
                  -not $managerName -or
                  $managerName -eq 'Not assigned') {
        'Investigation required'
    }
    else {
        'Ready for manual review'
    }

    # Make missing information explicit
    $department = if ($user.Department) {
        $user.Department
    }
    else {
        'Not defined'
    }

    $jobTitle = if ($user.JobTitle) {
        $user.JobTitle
    }
    else {
        'Not defined'
    }

    [PSCustomObject]@{
        DisplayName  = $user.DisplayName
        Department   = $department
        JobTitle     = $jobTitle
        Manager      = $managerName
        ReviewStatus = $status
    }
}

# Display results
Write-Host "`nCHECK 1: ACCOUNT STATUS AND ACTIVITY" -ForegroundColor Cyan
Write-Host 'Inactivity threshold: 90 days'
$activityReport | Format-Table -AutoSize

Write-Host "`nCHECK 2: SECURITY GROUP MEMBERSHIPS AND OWNERSHIP" -ForegroundColor Cyan
$groupReport | Format-Table -AutoSize

Write-Host "`nCHECK 3: ADMINISTRATIVE ROLE ASSIGNMENTS" -ForegroundColor Cyan
$roleReport | Format-Table -AutoSize

Write-Host "`nCHECK 4: ACCESS ALIGNMENT WITH JOB RESPONSIBILITIES" -ForegroundColor Cyan
$alignmentReport | Format-Table -AutoSize

# Create a dated folder for this review's evidence
$reportFolder = Join-Path (Split-Path -Parent $PSScriptRoot) ('Reports\' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $reportFolder -ErrorAction Stop | Out-Null

# Export CSV reports only after all four checks have completed
@($activityReport) | Export-Csv -Path (Join-Path $reportFolder 'account-activity.csv') -NoTypeInformation -Encoding UTF8
@($groupReport) | Export-Csv -Path (Join-Path $reportFolder 'group-access.csv') -NoTypeInformation -Encoding UTF8
@($roleReport) | Export-Csv -Path (Join-Path $reportFolder 'administrative-roles.csv') -NoTypeInformation -Encoding UTF8
@($alignmentReport) | Export-Csv -Path (Join-Path $reportFolder 'access-alignment.csv') -NoTypeInformation -Encoding UTF8

# Confirm completion
Write-Host "`nACCESS REVIEW REPORTS EXPORTED" -ForegroundColor Green
Write-Host $reportFolder
Write-Host 'No Entra ID changes made.'
