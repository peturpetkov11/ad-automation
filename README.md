# AD Automation

PowerShell-based automation toolkit for deploying and configuring
Windows Server Active Directory infrastructure.

## Goals

- Deploy a new Active Directory forest.
- Configure AD DS, DNS and DHCP.
- Create and organize Organizational Units.
- Provision domain users from CSV.
- Deploy baseline Group Policy Objects.
- Validate and document domain configuration.

## Environment

- Target OS: Windows Server 2025
- Target Shell: Windows PowerShell 5.1
- Primary Environment: Windows Server Core
- Development Environment: Fedora + Visual Studio Code

## Project Structure

- `scripts/` - Main deployment scripts.
- `modules/` - Reusable PowerShell functions.
- `config/` - Domain, OU and GPO configuration.
- `data/` - Input data templates.
- `tests/` - Automated tests.
- `docs/` - Documentation.
- `logs/` - Runtime logs.

## Status

Initial project skeleton. Implementation has not started.
