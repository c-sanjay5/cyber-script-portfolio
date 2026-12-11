
@echo off

REM Navigate to the Desktop and create the working directory
cd desktop
mkdir cmd_lab
cd cmd_lab

REM Display general CMD help and help for the DIR command
help
dir /?
dir

REM Create an initial inventory of the working directory
dir > inventory.txt

REM Display the contents of the inventory file
type inventory.txt

REM Create a text file and add a second line
echo first line > notes.txt
echo second line >> notes.txt

REM Display the contents of notes.txt
type notes.txt

REM Create a backup folder and copy notes.txt into it
mkdir backup
copy notes.txt backup

REM Create an archive folder and move the copied file into it
mkdir archive
move backup\notes.txt archive

REM Rename the archived file
ren archive\notes.txt notes_day1.txt

REM Search notes.txt for the word "first", ignoring capitalization
find /i "first" notes.txt

REM Create and then delete a temporary file
echo temporary > temp.txt
del temp.txt

REM Remove the now-empty backup folder
rmdir backup

REM Update the inventory to reflect the current directory contents
dir > inventory.txt

REM Add a summary of what was learned to notes.txt
echo I learned how to create folders, ask for help, create and edit text files, copy and move files, rename files, search files, and delete files. >> notes.txt

REM Display a completion message
echo Congratulations! cmd_lab is complete!

REM Pause so the user can review the results
pause
