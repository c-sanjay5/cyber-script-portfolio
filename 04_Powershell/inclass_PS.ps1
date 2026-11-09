#This is in-Class Activity

#Question 5 Display Version
$PSVersionTable.PSVersion #Major 7, Minor 6, Patch 6

#Question 6 Change to Download Directory
Set-Location C:\Users\student\Downloads #no longer at cyber-script-portfolio

#Question 7 List Extracted Evidence Files
#Expand-Archive -Path "C:\Users\student\Downloads" -DestinationPath "C:\Users\student\Downloads" "C:\Users\student\Downloads"
#above does not work since the path of the script and the download file was not in the same location
$relativeZipPath = "C:\Users\student\Downloads\Lab_Files_PS.zip" #variable to store the relative path of the zip file
$zipFile = (Get-Item $relativeZipPath).FullName #named it zipFile
$extractTo = "C:\Users\student\Downloads" #store destination in a variable
Expand-Archive -Path $zipFile -DestinationPath $extractTo -Force #extract zip file using the variables
Get-ChildItem -Path $extractTo #list the extracted files in the destination folder

#Question 8 Case Sensitivity
Get-Location 
get-location #not case sensitive
#getlocation #this does not work because the structure is not Verb-Noun, it is just one word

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
Get-ChildItem #this one lists subfolders
(Get-ChildItem).Count #this one counts the number of subfolders

#Question 12 Move Downloaded Copies to New Folders
#$DownloadFiles = "C:\Users\student\Downloads"
#$DestinationFolder = "C:\Users\student\Desktop\PowerShell-Lab"
#Move-Item -Path $DownloadFiles -Destination $DestinationFolder
#above codes move all downloaded files to the PowerShell-Lab folder
#Move-Item -Path "C:\Users\student\Downloads\Lab_Files_PS.zip"
#Copy-Item -Path "C:\Users\student\Downloads\Lab_Files_PS.zip" -Destination ".\"
#Move-Item -Path "C:\Users\student\Desktop\PowerShell-Lab\Lab_Files_PS.zip.\finance.xlsx" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Documents"
Set-Location C:\Users\student\Desktop\PowerShell-Lab
Move-Item -Path "C:\Users\student\Downloads\finance.xlsx" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Documents"
Move-Item -Path "C:\Users\student\Downloads\meeting_notes.txt" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Documents"
Move-Item -Path "C:\Users\student\Downloads\policy.docx" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Documents"
Move-Item -Path "C:\Users\student\Downloads\invoice.pdf" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Downloads"
Move-Item -Path "C:\Users\student\Downloads\setup.exe" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Downloads"
Move-Item -Path "C:\Users\student\Downloads\suspicious_link.url" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Downloads"
Move-Item -Path "C:\Users\student\Downloads\NetworkConnections.csv" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Downloads"
Move-Item -Path "C:\Users\student\Downloads\banner.jpg" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Pictures"
Move-Item -Path "C:\Users\student\Downloads\diagram.png" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Pictures"
Move-Item -Path "C:\Users\student\Downloads\payload1.tmp" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Temps"
Move-Item -Path "C:\Users\student\Downloads\payload2.tmp" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Temps"
Move-Item -Path "C:\Users\student\Downloads\policy_backup.docx" -Destination "C:\Users\student\Desktop\PowerShell-Lab\Backup"

#Question 13 List all files in PowerShell-Lab
Get-ChildItem -Path "C:\Users\student\Desktop\PowerShell-Lab" -Recurse #list all files in the PowerShell-Lab folder and its subfolders

#Question 14 Count files in PowerShell-Lab
(Get-ChildItem -Path "C:\Users\student\Desktop\PowerShell-Lab" -Recurse).Count #count all files in the PowerShell-Lab folder and its subfolders

#Question 15 Check whether docx and txt files exist in PowerShell-Lab
Test-Path "C:\Users\student\Desktop\PowerShell-Lab\Documents\policy.docx" 
Test-Path "C:\Users\student\Desktop\PowerShell-Lab\Backup\policy_backup.docx"
Test-Path "C:\Users\student\Desktop\PowerShell-Lab\Documents\policy.txt" #this one does not exist
Test-Path "C:\Users\student\Desktop\PowerShell-Lab\Backup\policy_backup.txt" #this one does not exist

#Question 16 Check whether a csv file exists and open it
Test-Path "C:\Users\student\Desktop\PowerShell-Lab\Downloads\NetworkConnections.csv"
code "C:\Users\student\Desktop\PowerShell-Lab\Downloads\NetworkConnections.csv" #open the csv file in VS Code

#Question 17 Save commands
#CTRL + S to save the commands in the PowerShell script file