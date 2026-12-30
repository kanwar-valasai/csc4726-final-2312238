

# Mini Office Server

**Name:** Kanwar Lal  
**Registration No:** 2312238  
**Section:** D

This is my final project for Systems and Network Administration (CSC 4726). In this project, I created a small office server using Ubuntu on WSL2.

The server has two departments, Sales and HR. Each department has its own users and folder.

**Sales users:**
- ali238
- sara238

**HR users:**
- omar238
- zara238

## Project Files

- **setup.sh:** This file creates the department groups, user accounts and folders. It also sets the required permissions for each folder.
- **backup.sh:** This file takes compressed backups of the department folders and saves them in `/srv/backups`.
- **crontab.txt:** This file contains the commands used to schedule automatic backups every day at 2:30 AM.
- **README.md:** This file contains information about the project and how to run it.

## Proof Folder

The proof folder contains the results of the tests performed during the project.

- **accounts.txt:** Shows the created users, their groups and folder permissions.
- **access.txt:** Shows the access test between Sales and HR users.
- **backup.txt:** Shows the backup script tests and the contents of the backup archive.
- **cron.txt:** Shows the cron service status and scheduled backup commands.
- **restore.txt:** Shows the deleted file being restored from the backup.

## How to Run

First, run the setup script:

```bash
sudo ./setup.sh 238
```

To take a backup:

```bash
sudo ./backup.sh sales238
sudo ./backup.sh hr238
```

Both departments are scheduled for automatic backups every day at 2:30 AM.

I also tested the folder permissions, backup creation and file restoration to check that everything was working correctly.

This project helped me understand Linux users, groups, permissions, backup scripts and cron scheduling.


