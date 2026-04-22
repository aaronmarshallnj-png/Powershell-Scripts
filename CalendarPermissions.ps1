# Connect to Exchange Online
Connect-ExchangeOnline

# Get a list of all mailboxes in the organization (domain: @OrgsDomainName.com)
$users = Get-Mailbox -resultSize Unlimited

# Create an empty array to store permissions
$permissions = @()

# Loop through each user to get the calendar folder permissions
foreach ($user in $users) {
    $calendar = Get-EXOMailboxFolderPermission -Identity "$($user.PrimarySmtpAddress):\Calendar"

    foreach ($perm in $calendar) {
        # Store the results in a custom Object
           $permissions += [PSCustomObject]@{
                User         = $user.PrimarySmtpAddress
                Calendar     = 'Calendar'
                UserType     = $perm.User
                AccessRights = $perm.AccessRights
                SharingPermissionFlags = $perm.SharingPermissionFlags
            }
        }
    }

    # Export the results to a CSV file (path can be modified to your needs)
    $permissions | Export-Csv -Path "C:\Calendar_Permissions.csv"
    # Disconnect from Exchange Online
    Disconnect-ExchangeOnline -Confirm:$false