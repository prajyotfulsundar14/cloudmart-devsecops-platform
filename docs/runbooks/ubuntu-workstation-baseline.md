# Runbook: Ubuntu Workstation Baseline

## Purpose

Collect a read-only baseline of an Ubuntu engineering workstation.

## Prerequisites

- Bash
- Standard Ubuntu system utilities
- Repository cloned locally

## Execution

From the repository root:

```bash
bash -n scripts/system-audit.sh
./scripts/system-audit.sh
```

## Collected information

- Operating system and kernel
- CPU and memory
- Root filesystem capacity
- User and group membership
- Network interface names and default route
- DNS lookup result
- DevOps tool availability and versions

## Security considerations

- Do not collect environment variables or credentials.
- Do not publish private network addresses or personal identifiers.
- Do not run the audit with elevated privileges.
- Review evidence before committing or publishing it.

## Limitations

The audit checks tool availability; it does not validate every tool's
functional configuration or cloud connectivity.

Cloud validation is outside this runbook's scope.
