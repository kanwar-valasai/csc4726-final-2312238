# CSC 4726 Final Project – Mini Office Server

## My Information

- **Name:** Kanwar Lal
- **Registration Number:** 2312238
- **Section:** D
- **Registration Suffix (N):** 238
- **GitHub:** kanwar-valasai

## Project Overview

This project implements a basic Mini Office Server using Ubuntu Linux on WSL2. It provides separate departments for Sales and HR, manages user accounts and group permissions, creates compressed backups, and schedules automatic nightly backups using cron.

## 1. User and Group Management

The setup script creates two department groups:

- sales238
- hr238

It creates four users:

| User | Department |
|---|---|
| ali238 | Sales |
| sara238 | Sales |
| omar238 | HR |
| zara238 | HR |

Department directories:

- `/srv/sales238`
- `/srv/hr238`

Both directories use permission `2770`. The setgid bit ensures newly created files inherit the directory's group.

The backup directory `/srv/backups` is owned by root and has permission `700`.

Run the setup script:

```bash
sudo ./setup.sh 238
```

## 2. Access Control

Sales users can access the Sales directory, while HR users can access the HR directory.

Users outside a department cannot access that department's directory.

The access-control test demonstrates that `omar238` cannot access `/srv/sales238`.

## 3. Backup Management

The `backup.sh` script creates compressed `.tar.gz` archives of department directories.

Example:

```bash
sudo ./backup.sh sales238
sudo ./backup.sh hr238
```

Backups are stored in:

```text
/srv/backups/
```

The script checks whether a team argument is provided and whether the requested department directory exists.

## 4. Automatic Backup Scheduling

The root crontab schedules both department backups every day at 2:30 AM.

```cron
30 2 * * * /home/kanwar/csc4726-final-2312238/backup.sh sales238
30 2 * * * /home/kanwar/csc4726-final-2312238/backup.sh hr238
```

The cron service must be running for scheduled backups to execute.

## 5. Backup Restoration

The restoration test demonstrates recovery of a deleted Sales file from its compressed backup.

Restore command:

```bash
sudo tar -xzf /srv/backups/sales238_$(date +%F).tar.gz -C /
```

The restored file is:

```text
/srv/sales238/target.txt
```

Its original contents were verified after restoration.

## 6. Proof and Evidence

The `proof/` directory contains:

- `accounts.txt` – user, group and directory configuration.
- `access.txt` – department access-control testing.
- `backup.txt` – backup script testing and archive contents.
- `cron.txt` – cron service status and root crontab.
- `restore.txt` – deleted-file restoration evidence.

## 7. Backup Strategy

In a real office environment, backups should follow the 3-2-1 principle: maintain three copies of important data, use two different storage types, and keep one copy off-site. Backup archives should also be tested regularly to confirm that files can be restored successfully.

## Conclusion

The Mini Office Server demonstrates Linux user and group administration, directory permissions, compressed backups, cron scheduling, and file restoration using Ubuntu.

