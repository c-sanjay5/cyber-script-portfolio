ls #Check directory
cd ~/Downloads #Navigate to Downloads
pwd #Checks path
ls #Check directory in Downloads
unzip bash_practical_lab_package.zip -d bash_practical_labs #Unzips file
ls #Checks Downloads again after unzipping
cd bash_practical_labs #Navigate to unzipped folder
ls #Check directory in bash_practical_labs

#Part A: Searching Logs for Suspicious Activity
cat auth.log #Opens raw log file
grep Failed auth.log | wc -l #Filters failed attempts and counts them

#Part B: Collecting a System Snapshot
echo "System Triage Report" > report.txt #Creates report file
date >> report.txt #Adds date to report
cat report.txt #ANSWER TO QUESTION: WHAT WOULD BE THE CODE TO CHECK THE CONTENT
uname -a >> report.txt #Adds system information to report
df -h >> report.txt #Adds disk usage information to report
ps aux >> report.txt #Adds running processes to report
who >> report.txt #Adds logged in users to report

#Part C; Investigating and Organizing Files
cd practice_files #Navigate to practice_files
ls #Check directory in practice_files
grep -l "keyword" * #Keyword search in practice_files
cat file0.txt #Opens file0.txt to check content
ls -lt #Lists files in long format sorted by modification time

#Part D: Building a Small Triage Script
cd .. #Go up one level in folder tree, in this case it is bash_practical_labs
ls #Check directory in bash_practical_labs
cat triage_starter.sh #Opens triage_starter.sh to check content
nano triage_starter.sh #Opens triage_starter.sh in nano editor to edit
echo "Kernel information:" 
uname -a
echo "Recent authentication failures (if auth.log is present):"
grep "Failed password" auth.log | tail -n 10 #Added lines 35-38 in nano editor

#INSIDE TERMINAL ctrl + o, then enter to save changes, then ctrl + x to exit nano editor
#then
chmod +x triage_starter.sh #Makes triage_starter.sh executable (change modification)
ls -l triage_starter.sh #Checks permissions of triage_starter.sh