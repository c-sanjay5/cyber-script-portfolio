cd desktop
mkdir cmd_lab
cd cmd_lab
help
dir /?
dir
dir > inventory.txt
type inventory.txt
echo first line > notes.txt
echo second line >> notes.txt
type notes.txt
mkdir backup
copy notes.txt backup 
mkdir archive
move backup\notes.txt archive
ren archive\notes.txt notes_day1.txt
find /i "first" notes.txt
echo temporary > temp.txt
del temp.txt
rmdir backup
echo archive > inventory.txt
echo within archive is notes_day1.txt >> inventory.txt
echo inventory.txt >> inventory.txt
echo notes.txt >> inventory.txt
echo I learned how to create folders, ask for help, create and edit text files, copy and move files, rename files, search files, and delete files. >> notes.txt
echo Congratulations! cmd_lab is complete!
pause