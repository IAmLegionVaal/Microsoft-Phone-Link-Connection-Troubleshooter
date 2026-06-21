#requires -Version 5.1
<# Created by Dewald Pretorius. #>
[CmdletBinding(SupportsShouldProcess=$true)]
param([ValidateSet('Diagnose','ResetCache','RestartService','FlushDns')][string]$Action='Diagnose',[string]$OutputPath=(Join-Path ([Environment]::GetFolderPath('Desktop')) 'Phone_Link_Repair'))
$ErrorActionPreference='Stop';$cachePath="$env:LOCALAPPDATA\Packages\Microsoft.YourPhone_8wekyb3d8bbwe\LocalCache";$service='PhoneSvc'
New-Item -ItemType Directory -Path $OutputPath -Force|Out-Null;$stamp=Get-Date -Format yyyyMMdd_HHmmss;$log=Join-Path $OutputPath "Repair_$stamp.log";function Log($m){$l='{0:u} {1}'-f(Get-Date),$m;Write-Host $l;Add-Content $log $l}
[ordered]@{Action=$Action;Process=@(Get-Process PhoneExperienceHost -ErrorAction SilentlyContinue|Select-Object Name,Id);CacheExists=(Test-Path $cachePath);Service=(Get-Service $service -ErrorAction SilentlyContinue|Select-Object Name,Status,StartType);Graph443=(Test-NetConnection 'graph.microsoft.com' -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue)}|ConvertTo-Json -Depth 5|Set-Content (Join-Path $OutputPath "PreRepair_$stamp.json")
if($Action -eq 'Diagnose'){Log '[COMPLETE] Snapshot saved.';exit 0}
try{if($Action -eq 'ResetCache' -and $PSCmdlet.ShouldProcess($cachePath,'Back up and reset Phone Link cache')){if(Get-Process PhoneExperienceHost -ErrorAction SilentlyContinue){throw 'Close Phone Link before resetting its cache.'};if(Test-Path $cachePath){$backup="$cachePath.backup-$stamp";Move-Item $cachePath $backup -Force;New-Item -ItemType Directory $cachePath -Force|Out-Null;Log "[BACKUP] $backup"}}
elseif($Action -eq 'RestartService' -and $PSCmdlet.ShouldProcess($service,'Restart service')){Restart-Service $service -Force;Start-Sleep 2;if((Get-Service $service).Status -ne 'Running'){throw 'PhoneSvc did not return to Running.'}}
elseif($Action -eq 'FlushDns' -and $PSCmdlet.ShouldProcess('Windows DNS client cache','Clear')){Clear-DnsClientCache}}catch{Log "[FAILED] $($_.Exception.Message)";exit 5};Log '[COMPLETE] Repair completed.';exit 0
