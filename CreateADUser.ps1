#Script to Create a new Active Directory User#

#Variables#
$username = Read-Host -Prompt "Enter the username"
$logonname = Read-Host -Prompt "Enter the logon name [FirstInitialLastName@organizationname.local]"
$title = Read-Host -Prompt "Enter the user's title"
$mail = Read-Host -Prompt "Enter the user's email address"
$password = Read-Host -AsSecureString -Prompt "Enter the user's password"
$enabled = 1
$description = Read-Host -Prompt "Enter a description for the user"
$department = Read-Host -Prompt "Enter the user's department"
$company = Read-Host -Prompt "Enter the user's company"
$ou = Read-Host -Prompt "Enter the OU"

#New User Commands#
New-ADUser -Name $username -AccountPassword $password -enabled $enabled -otherAttributes @{
    'UserPrincipalName' = $logonname;
    'title' = $title;
    'mail' = $mail;
    'description' = $description; 
    'department' = $department; 
    'company' = $company;
    'DisplayName' = $username;
    }