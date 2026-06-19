#requires -Version 5.1
<# Created by Dewald Pretorius #>
param([string]$OutputPath)
if(-not $OutputPath){$OutputPath="$([Environment]::GetFolderPath('Desktop'))\Phone_Link_Reports"};New-Item $OutputPath -ItemType Directory -Force|Out-Null
$app=Get-AppxPackage '*YourPhone*' -ErrorAction SilentlyContinue;$bt=Get-Service bthserv -ErrorAction SilentlyContinue;$devices=Get-PnpDevice -Class Bluetooth -ErrorAction SilentlyContinue|Select-Object FriendlyName,Status,InstanceId
@('MICROSOFT PHONE LINK CONNECTION TROUBLESHOOTER','Created by Dewald Pretorius',"Generated: $(Get-Date)",($app|Select-Object Name,Version,Status,InstallLocation|Format-List|Out-String -Width 220),"Bluetooth service: $($bt.Status)",($devices|Format-Table -AutoSize|Out-String -Width 220),'Guidance: verify pairing, Bluetooth, Wi-Fi, mobile permissions, notifications, account match, background activity, and app package health.')|Set-Content (Join-Path $OutputPath 'Report.txt') -Encoding UTF8