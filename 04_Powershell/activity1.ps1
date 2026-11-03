



#Want to write hello, powershell
Write-Output "Hello, PowerShell"
Get-Date

#Class Activity
$computer = $env:COMPUTERNAME
$checkedAt = Get-Date
Write-Output "Checking $computer at $checkedAt"

#Class Activity 2 |
Get-Process | Where-Object{$_.CPU -gt 10} | Select-Object ProcessName, Id, CPU