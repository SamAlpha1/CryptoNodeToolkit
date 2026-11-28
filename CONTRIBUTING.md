# Contributing

## Scope and safety

This toolkit performs node and RPC diagnostics. Keep diagnostic commands non-destructive by default. Never add implicit service restarts, firewall changes, package installation, or remote command execution to a health-check path.

## Validation

- Validate hostnames, ports, and user-controlled values before using them in shell commands.
- Prefer argument arrays and positional parameters over interpolated shell strings.
- Quote shell expansions and use fixed-string matching where regular expressions are not intended.
- Add regression tests for shell metacharacters, malformed hosts, invalid ports, and command failures.
- Ensure failures remain visible; do not mask them with unconditional success fallbacks.

## Pull requests

Include the threat or failure scenario, the exact tests run, and any operational side effects. Do not include real credentials, private keys, or production host details. Report security issues privately using the instructions in [SECURITY.md](SECURITY.md).
