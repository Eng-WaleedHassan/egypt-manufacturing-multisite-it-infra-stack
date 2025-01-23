<#
.SYNOPSIS
    Creates Egypt multi-site OU hierarchy (NewCairo-HQ, 10thRamadan-Factory, Alex-Logistics) with hardened baselines.
#>
Import-Module ActiveDirectory
$baseDN = (Get-ADDomain).DistinguishedName
foreach ($site in @("NewCairo-HQ","10thRamadan-Factory","Alex-Logistics")) {
    New-ADOrganizationalUnit -Name $site -Path $baseDN -ProtectedFromAccidentalDeletion $true -ErrorAction SilentlyContinue
    foreach ($sub in @("Workstations","Servers","Users","ServiceAccounts")) {
        New-ADOrganizationalUnit -Name $sub -Path "OU=$site,$baseDN" -ProtectedFromAccidentalDeletion $true -ErrorAction SilentlyContinue
    }
}
Write-Host "Egypt multi-site OU structure provisioned." -ForegroundColor Green
