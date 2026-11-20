#PARTS A & B
#Question 2
import re #Imports ReGex
import sqlite3 #Imports SQLite for Part C
valid_records = 0 #Starts counter from 0 for Question 5
threshold = 5 #For security alerts
alerts = 0 #Starts alert counter from 0
records = [] #This creates a place for us to store records
#Opens file
with open("security_log.txt", encoding="utf-8") as file: #INDENTATION IS VERY IMPORTANT
    for line in file:
        # Search for usernames and failed attempts
        match = re.search(r"user=([A-Za-z]+)\s+failed=(\d+)", line)

        #Question 3
        #Extract failed attempts -> integer
        #failed_attempts = int(match.group(2)) SEE BELOW

        #Question 4
        #Check if any matches
        if match:
            #Extract user
            username = match.group(1)
            #Failed attempts -> integer
            failed_attempts = int(match.group(2))
            valid_records += 1 #+1 after every valid record (for Question 5)
            #Print info
            #print(username, failed_attempts) #DOES NOT INCLUDE ALERT/NO ALERT
            if failed_attempts >= threshold:
                status = "ALERT"
                alerts += 1 #+1 for every ALERT
            else:
                status = "NO ALERT"
            records.append((username, failed_attempts, status))
            print(username, failed_attempts, status)

        else:
            #Skip and print message
            print("Skipped malformed record")

#Prints valid records, number of alerts
print("Total valid records:", valid_records)
print("Total number of alerts:", alerts) #an alert is a flag, not proof of compromise

#PART C
connection = sqlite3.connect("login_review.db") #Connect to db
cursor = connection.cursor () #Cursor to execute SQL commands

cursor.execute("DROP TABLE IF EXISTS login_results") #Remove table if it already exists. If it doesn't, create a new one. 

cursor.execute( #Create table with the provided information in db
    """CREATE TABLE login_results (
        username TEXT,
        failed_attempts INTEGER,
        status TEXT
    )"""
)

#Insert records into db, executemany() is used because we want it to run multiple times for multiples values/records
cursor.executemany("""
INSERT INTO login_results (username, failed_attempts, status)
VALUES (?, ?, ?)
""", records)

connection.commit() #Saves changes
connection.close() #Close db connection

#PART D
connection = sqlite3.connect("login_review.db") #Reconnecting to db
cursor = connection.cursor() # Cursor to execute SQL commands

#Filter by ALERT status
cursor.execute("""
SELECT * FROM login_results
WHERE status = 'ALERT'
""")

results = cursor.fetchall() #Retrieve ALL rows that match (fetchall)

for row in results: 
    print(row) #Displays all rows that match

cursor.execute("SELECT COUNT(*) FROM login_results") #Counts records stored in login_results

total_records = cursor.fetchone()[0] #Retrieves the count

print("Total db records:", total_records) #Displays the count

#Count records flagged ALERT
cursor.execute("""
SELECT COUNT(*) FROM login_results
WHERE status = 'ALERT'
""")

total_alerts = cursor.fetchone()[0] #Retrieve ALERT count

print("Total db alerts:", total_alerts) #Displays ALERT count

connection.close() #Close db connection
