# My first Python script

print("Hello, Cybersecurity!")
print("Python is working!")

import sys
print(sys.version)
print("Interpreter is working")

#Mini Lab 1: Comments and Output
print (2+2)
print("Welcome to Python")

#Mini Lab 1: Variables store named information
username = "Caristha"
login_attempts = 2
print(username)
print(login_attempts)

#Mini Lab 2: Examining a data type
username = "Caristha"
attempts = 2
print(type(username))
print(type(attempts))

#Mini Lab 2: Input is text
username = input("Enter username: ")
attempts = input("Failed attempts: ")
print(type(username))
print(type(attempts))

#Mini Lab 2: Convert text to a number
attempts = int(input("Failed attempts: "))
print(type(attempts))
print(attempts)

#Mini Lab 3: Alert or no alert?
attempts = int(input("Failed attempts: "))
if attempts >= 3:
    print("Security alert")
else:
    print("No alert")

#Mini Lab 3: Indentation matters
attempts = 4
if attempts >= 3:
    print("Security alert")
    print("Review complete")

#Mini Lab 4: A simple list
users = ["Alice", "Bob", "Charlie", "Caristha"]
print(users)
print(users[3])

#Mini Lab 4: Repeat with a loop
users = ["Alice", "Bob", "Charlie"]
for user in users:
    print("Checking account:", user)

users = ["Alice", "Bob", "Charlie", "John"]
for user in users:
    print("Checking account:", user)

#Mini Lab 4: Records in dictionaries
record = {"username": "Alice", "failed_attempts": 2}
print(record["username"])
print(record["failed_attempts"])

#Mini Lab 4: Loop through login records
records = [{"username": "Alice", "failed_attempts": 0},
           {"username": "Bob", "failed_attempts": 3}]
for record in records:
    print(record["username"], record["failed_attempts"])

#Mini Lab 5: Define, then call
def check_account(username):
    print("Checking account:", username)

check_account("Alice")
check_account("Bob")

import datetime
print(datetime.date.today())

attempts = int(input("Failed attempts: "))
print(attempts)


