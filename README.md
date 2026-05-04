# Gym Management System - CS50 SQL Final Project

## Video Overview

[Video Link](https://youtu.be/yMod-UJLwxY)

## Description

SQLite-based gym managment system for handling all aspects of data in modern a gym, such as: current members, staff, equipment, training sessions.

## Basic Features

* Adding and removing members or staff.
* Members purchasing a membership under the supervision of a staff member.
* Members can search for and connect with private trainers based on experience and pricing.
* Members logging their sessions using their ID cards on entering — or similar.
* Members looking up a certain workout plan in which they can follow for their training session.
* Staff members adding a new purchased item or workout equipment to the database.
* Staff members viewing memberships details and managing them.

## Requirements

You need SQLite3 installed on your system.

- Download from: [SQLite Official Website](https://www.sqlite.org/download.html)
- Or install via package manager

### Windows
Download the precompiled binaries from the official SQLite website.

### Linux (Debian/Ubuntu)
sudo apt install sqlite3

### macOS
brew install sqlite

## How to Run

1. Open a terminal in the project folder

2. Create the database:
``` bash
sqlite3 project.db < schema.sql
```

3. Open the database:
``` bash
sqlite3 project.db
```

4. Run queries or test the project using:
``` bash
.read queries.sql
```

5. View tables:
``` bash
.tables
```

## Tech Stack
* SQL (SQLite)

## More Details
See [DESIGN.md](DESIGN.md) for thorough technical explanation.