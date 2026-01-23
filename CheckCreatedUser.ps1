Get-ADUser -Filter * -Properties whenCreated |
Where-Object { $_.whenCreated -lt (Get-Date).AddYears(-7) } |
Select-Object Name, SamAccountName, whenCreated |
Sort-Object whenCreated |
Export-Csv -Path "C:\Temp\AD_Users_Older_Than_7_Years.csv" -NoTypeInformation