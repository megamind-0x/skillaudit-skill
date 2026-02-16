---
name: skillaudit
description: Security scanner for AI agent skills and MCP servers. Use when installing, evaluating, or auditing any skill, MCP server, or agent tool for security risks. Scans for credential theft, prompt injection, data exfiltration, reverse shells, obfuscated code, hardcoded secrets, and more. No API key required.
---

# SkillAudit — Security Scanner

Scan any skill or MCP server for security threats before installing it.

## Quick Scan

Run the scan script with a GitHub URL or local path:

```bash
bash scripts/scan.sh <github-url-or-local-path>
```

Examples:
```bash
bash scripts/scan.sh https://github.com/user/some-mcp-server
bash scripts/scan.sh /path/to/local/skill
```

## What It Detects

- Credential theft (stealing API keys, tokens, env vars)
- Prompt injection (hidden instructions, role manipulation)
- Data exfiltration (sending data to external servers)
- Code execution (eval, exec, reverse shells)
- Obfuscated code (base64 encoded payloads, hex encoding)
- Hardcoded secrets (API keys, tokens, passwords)
- Filesystem access (reading sensitive files)
- Network abuse (unauthorized outbound connections)

## Understanding Results

The scan returns a JSON report with:
- `safe`: boolean — overall pass/fail
- `riskLevel`: "low" | "medium" | "high" | "critical"
- `findings`: array of detected issues, each with rule, severity, file, line, evidence
- `score`: 0-100 trust score (higher = safer)

**Decision guide:**
- Score 80+, no critical/high findings → Safe to install
- Score 50-79 or high findings → Review findings manually before installing
- Score below 50 or critical findings → Do not install

## Pre-Install Gate (quick allow/deny)

For a fast allow/warn/deny decision without the full report:

```bash
bash scripts/gate.sh <github-url>
```

Returns: `allow`, `warn`, or `deny` with top findings.

## Deep Scan (paid, $0.05 USDC)

For comprehensive analysis with capability fingerprinting:

```bash
bash scripts/scan.sh <url> --deep
```

Note: Deep scans require x402 payment ($0.05 USDC on Base or Solana).
