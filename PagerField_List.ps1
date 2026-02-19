GET-ADUser -Filter * -Properties Pager | 
Select-Object Name, SAMAccountName, Pager |
Export-Csv -Path "C:\Temp\PagerList.csv" -NoTypeInformation