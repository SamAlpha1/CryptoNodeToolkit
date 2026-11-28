# CryptoNodeToolkit

Small operational toolkit for inspecting and validating Web3/node hosts on Ubuntu.

## Included checks
- CPU, memory and disk summary
- Docker availability and running containers
- systemd services matching a configurable pattern
- TCP reachability for a configurable RPC endpoint
- configurable service matching using literal text (not a regular expression)
- input validation for RPC host and port before the TCP probe

## Usage
```bash
chmod +x node-toolkit.sh
./node-toolkit.sh

SERVICE_PATTERN=node RPC_HOST=127.0.0.1 RPC_PORT=8545 ./node-toolkit.sh
```

The toolkit is read-only: it reports host state and tests a TCP connection, but does not change node configuration. `SERVICE_PATTERN` is matched as fixed text. `RPC_HOST` accepts letters, digits, dots, underscores, colons and hyphens; `RPC_PORT` must be between 1 and 65535.

---

## More from SamAlpha1

Before running unfamiliar GitHub or Web3 code, scan the account and its public repositories with **[GitHub Trust Auditor](https://samalpha1.github.io/GitHubTrustAuditor/)**.

Maintained by **[SamAlpha1](https://github.com/SamAlpha1)** · Follow **[@samalpha_ on X](https://x.com/samalpha_)**
