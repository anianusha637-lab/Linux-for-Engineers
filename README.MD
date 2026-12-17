# Server Setup Script

## Mini capstone

A Bash administration script that creates or reuses a Linux user, creates a target folder, assigns it to that user's primary group, applies a requested permission mode, and checks the resulting account and access.

## Requirements

- Runs on Linux with Bash 4+ and standard GNU/Linux account and filesystem utilities.
- Must be run as root, normally through `sudo`.
- The user name, absolute directory path, and optional three-digit octal mode are provided explicitly.
- Default folder mode is `750`: owner can read/write/traverse; group can read/traverse; others have no access.
- The script is idempotent for an existing account and folder: it reuses the account and reapplies the requested directory owner and mode.

## Run

Copy the project to the Linux host, then run:

```bash
chmod +x server_setup.sh
sudo ./server_setup.sh --user appsvc --directory /srv/appsvc/data --mode 750
```

The script creates the account with a home directory and `/bin/bash` shell if it does not already exist. It creates the folder as needed, changes its owner and group to the account and its primary group, then applies the chosen mode.

Run `./server_setup.sh --help` to view options. Add `--dry-run` to validate the arguments and preview planned changes without root privileges or system modifications. A dry run does not perform the final ownership, mode, or access checks. Use a dedicated data folder because the script intentionally changes ownership and permissions of the directory you specify.

## Health check

The script fails immediately if an input is invalid, a required command is missing, setup fails, or a verification does not match. At the end, it verifies:

1. The account can be looked up and its primary group can be read.
2. The target folder owner and group match the requested user.
3. The folder mode exactly matches the requested mode.
4. The target user can read, write, and traverse the folder.

A successful run prints `Setup and health check completed successfully.`

## Files

- `server_setup.sh` — executable setup and health-check script.
- `README.md` — usage, assumptions, security notes, and acceptance criteria.

## Acceptance criteria

- [ ] Script exits with status 0 on a supported Linux host when run with valid arguments and required privileges.
- [ ] Target account exists after setup.
- [ ] Folder ownership is the requested account and its primary group.
- [ ] Folder mode exactly matches the requested three-digit octal value.
- [ ] The target user can read, write, and traverse the folder.
- [ ] Invalid options, non-absolute paths, protected system roots, missing dependencies, and insufficient privileges produce a clear error and nonzero exit status.

## Safety and scope

This script performs real system changes when run as root. It refuses `/` and several critical system roots, but it cannot determine whether every arbitrary path is safe for your host. Review the `--directory` value before execution and use a dedicated application directory. It modifies the folder itself; it does not recursively change existing contents. It does not configure a password, SSH access, sudo privileges, or account expiration.

## Validation note

The script could not be executed end to end in this environment. A Git Bash executable is present, but the operating system denied its startup; WSL is not installed. Run the script on a disposable Linux VM or test host first. For a non-mutating syntax check on Linux, run `bash -n server_setup.sh`.
