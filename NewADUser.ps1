$ou = Read-Host -Prompt "Input OU Name"

New-ADOrganizationalUnit -Name $ou -Path "OU=Departments,DC=example,DC=local"