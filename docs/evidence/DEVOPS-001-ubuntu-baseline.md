# DEVOPS-001: Ubuntu Workstation Baseline

**Environment:** Ubuntu workstation
**Date:** 2026-12-02
**Repository:** cloudmart-devsecops-platform
**Evidence type:** Local validation

## Audit Results
```text

========== AUDIT METADATA ==========
Timestamp: 2026-12-02 (local audit)
Audit user: <redacted>
Architecture: x86_64

========== OPERATING SYSTEM ==========
Distribution: Ubuntu 26.04.1 LTS
OS ID: ubuntu
Version: 26.04
Kernel: 7.0.0-14-generic

========== CPU AND MEMORY ==========
Logical CPUs: 8
CPU: Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz
Cores per socket: 4
Memory total: 18Gi
Memory available: 14Gi
Swap total: 8.0Gi
Swap used: 1.7Gi

========== STORAGE ==========
Root filesystem size: 457G
Root filesystem used: 59G
Root filesystem available: 375G
Root filesystem usage: 14%

========== USER AND GROUPS ==========
Current user: <redacted>
UID: <redacted>
Groups: <redacted>
Sudo group membership: yes (interactive sudo authentication verified)

========== NETWORK CONFIGURATION ==========
Interfaces: <redacted>
Default route interface: <redacted>
DNS lookup for github.com: successful

========== DEVOPS TOOLCHAIN ==========
git              installed: git version 2.53.0
python3          installed: Python 3.14.4
pip3             installed: pip 25.1.1 from /usr/lib/python3/dist-packages/pip (python 3.14)
bash             installed: GNU bash, version 5.3.9(1)-release (x86_64-pc-linux-gnu)
curl             installed: curl 8.18.0 (x86_64-pc-linux-gnu) libcurl/8.18.0 OpenSSL/3.5.5 zlib/1.3.1 brotli/1.2.0 zstd/1.5.7 libidn2/2.3.8 libpsl/0.21.2 libssh2/1.11.1 nghttp2/1.68.0 librtmp/2.3 mit-krb5/1.22.1 OpenLDAP/2.6.10
jq               installed: jq-1.8.1
node             installed: v22.22.1
npm              installed: 9.2.0
docker           installed: Docker version 29.1.3, build 29.1.3-0ubuntu4.1
terraform        not installed
ansible          not installed
aws              not installed
kubectl          not installed
helm             not installed
gh               not installed

========== AUDIT COMPLETE ==========
Mode: Read-only
No system-modifying commands intentionally invoked.
```

## Validation
- Bash syntax validation: passed
- Audit execution: passed
- No system-modifying commands intentionally invoked
- Cloud validation: not performed
