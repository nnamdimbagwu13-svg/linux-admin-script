# Linux Administration Scripts

A collection of Bash scripts developed to automate and simplify common Linux system administration tasks.

This repository contains practical utilities for user management, networking, security, service management, and system monitoring. Each script addresses a specific administrative task and is organised into its respective category.

## Repository Structure

```text
linux-admin-scripts/
├── monitoring/
├── networking/
├── security/
├── system-management/
└── user-management/
```

## Scripts

### User Management

- **onboarding.sh** – Automates user onboarding by creating user accounts, managing group membership, and creating missing users and groups.
- **user_create.sh** – Checks for existing users and creates accounts when necessary.

### Networking

- **IP_checker.sh** – Tests connectivity to specified IP addresses.

### Security

- **Password_generator.sh** – Generates passwords with configurable options.

### System Management

- **service_checker.sh** – Checks and manages system services, including starting, stopping, and restarting them.

### Monitoring

- **log_parser.sh** – Parses and summarises log files.
- **sage.health.sh** – Monitors the health of the Sage Linux server.

## Requirements

- A Linux environment.
- Bash.
- Appropriate system permissions for scripts that manage users, groups, or services.
- Any additional utilities required by individual scripts.

## Usage

Clone the repository:

```bash
git clone <repository-url>
cd linux-admin-scripts
```

Navigate to the relevant category and execute the desired script:

```bash
chmod +x script-name.sh
./script-name.sh
```

Refer to individual script documentation for specific options and requirements.

## Disclaimer

These scripts are provided for educational and practical system administration purposes. Review scripts and understand their behaviour before executing them, particularly those requiring elevated privileges.

## License

To be determined.
