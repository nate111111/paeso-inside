# Paseo 0.22.4 for a closed network (Windows x64)

Paseo is a backup host for coding agents. Orca stays the main pick. License: Apache 2.0.
Source code: the repo `paeso-source-inside`.

## Install

1. Run `powershell -ExecutionPolicy Bypass -File .\join_parts.ps1`. It joins the two parts and checks the checksum.
2. Run `Paseo-Setup-0.22.4-x64.exe`.

## Set up

- At first start, say **no** to the relay (`relay.paseo.sh`). Connect directly.
- Never run `paseo hub connect`.
- The app checks for updates every 6 hours. No off switch was found. The check fails on a closed network.
- Claude Code on the internal service, and DeepSeek Harness as an ACP agent, go in `~/.paseo/config.json`. Replace the `<...>` values:

```json
{
  "agents": {
    "providers": {
      "internal-claude": {
        "extends": "claude",
        "label": "Claude (internal)",
        "env": {
          "ANTHROPIC_BASE_URL": "<internal service URL>",
          "ANTHROPIC_AUTH_TOKEN": "<your token>"
        }
      },
      "dsh": {
        "extends": "acp",
        "label": "DeepSeek Harness",
        "command": ["dsh", "--profile", "acp"]
      }
    }
  }
}
```

Turn off DeepSeek Harness uploads: set `DSH_TELEMETRY_MODE=DISABLED`.

## What can leave the PC

- The relay, only if you say yes.
- The hub, only with `paseo hub connect`.
- The update check.
- The default app address `https://app.paseo.sh` is in the config.

No analytics libraries were found in the source (read, not run).

## Test list (not tested on Windows or inside)

- [ ] The script joins the parts and the installer runs.
- [ ] It starts with no internet.
- [ ] The relay is declined.
- [ ] Claude Code works with the internal service.
- [ ] DeepSeek Harness works as an ACP agent.
