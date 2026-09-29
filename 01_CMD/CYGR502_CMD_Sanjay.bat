@echo off
cd CSANJAY\Desktop
mkdir cmd_lab
cd cmd_lab
help
dir /?
dir
dir > inventory.txt
echo first line > notes.txt
echo second line >> notes.txt
type notes.txt
mkdir backup
copy notes.txt backup
mkdir archive
