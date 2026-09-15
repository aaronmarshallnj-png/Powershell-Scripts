#Checks all User Accounts and lists enabled accounts that do not have a manager

Import-Module ActiveDirectory

$DomainDN = (Get-ADDomain).DistinguishedName

Get-ADUser -Filter {Enabled -eq $true} `
    -SearchBase $DomainDN `
    -SearchScope Subtree `
    -Properties Manager |
Where-Object { -not $_.Manager } |
Select-Object Name, SamAccountName, UserPrincipalName