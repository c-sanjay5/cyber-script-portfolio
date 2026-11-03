#This is in-Class Activity

#Question 5 Display Version
$PSVersionTable.PSVersion #Major 7, Minor 6, Patch 6

#Question 6 Change to Download Directory
Set-Location C:\Users\student\Downloads #no longer at cyber-script-portfolio

#Question 7 List Extracted Evidence Files
#Expand-Archive -Path "C:\Users\student\Downloads" -DestinationPath "C:\Users\student\Downloads" "C:\Users\student\Downloads"
#above does not work since the path of the script and the download file was not in the same location
$relativeZipPath = "C:\Users\student\Downloads\Lab_Files_PS.zip"
$zipFile = (Get-Item $relativeZipPath).FullName
$extractTo = "C:\Users\student\Downloads"
Expand-Archive -Path $zipFile -DestinationPath $extractTo -Force

#Question 8 Case Sensitivity
Get-Location 
get-location #not case sensitive

#Question 9 Create and Name a Folder #make sure which working directory you are in
New-Item -Path C:\Users\student\Desktop -Name "PowerShell-Lab" -ItemType Directory

#Question 10 Create subfolders
#New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Documents", "Downloads", "Pictures", "Temps", "Backup", "Output" -ItemType Directory
#above did not run because it is not capable of creating multiple folders in one command
New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Documents" -ItemType Directory
New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Downloads" -ItemType Directory
New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Pictures" -ItemType Directory
New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Temps" -ItemType Directory
New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Backup" -ItemType Directory
New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name "Output" -ItemType Directory

#Cheating for later
#$folders = "Documents", "Downloads", "Pictures", "Temps", "Backup", "Output"
#foreach ($folder in $folders) {
#   New-Item -Path C:\Users\student\Desktop\PowerShell-Lab -Name $folder -ItemType Directory
#}

#Question 11 List all folders in PowerShell-Lab
Set-Location C:\Users\student\Desktop\PowerShell-Lab
Get-ChildItem #this one list subfolders
(Get-ChildItem).Count #this one counts the number of subfolders

#Question 12 Move Downloaded Copies to New Folders
#$DownloadFiles = "C:\Users\student\Downloads"
#$DestinationFolder = "C:\Users\student\Desktop\PowerShell-Lab"
#Move-Item -Path $DownloadFiles -Destination $DestinationFolder
#above codes move all downloaded files to the PowerShell-Lab folder
#Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS.zip"
Copy-Item -Path "C:\Users\student\Downloads\Lab_Files_PS.zip" -Destination ".\"
Move-Item -Path "C:\Users\student\Desktop\PowerShell-Lab\Lab_Files_PS.zip\finance.xlsx" -Destination ".\Documents"
