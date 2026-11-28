# secrets_guard

Pre-commit hook that blocks commits containing secrets or explicit personal data.

## Requirements

- Git
- gitleaks (`brew install gitleaks`)

## Install in a project

Run the installer from any directory:

```bash
~/.config/githooks/install /path/to/project
```

The installer creates this symlink:

```text
<project>/.git/hooks/pre-commit -> ~/.config/githooks/secrets_guard
```

It refuses to overwrite an existing `pre-commit` hook. Remove or rename that hook first.

## Manual install

```bash
ln -s ~/.config/githooks/secrets_guard /path/to/project/.git/hooks/pre-commit
```

Use `git rev-parse --git-path hooks` instead of `.git/hooks` in worktrees.

## What it checks

The hook scans the full content of added, modified, renamed, copied, and retyped staged files.

Rules come from `secrets_guard.toml`:

- gitleaks default rules: provider tokens, API keys, private keys, and similar secrets
- database URLs with inline passwords
- URLs with inline credentials
- explicit personal data: US SSN, Russian passport, payment card, phone number

`gitleaks:allow` comments and `.gitleaksignore` files cannot suppress findings. The hook fails closed if gitleaks is missing or errors.

## Limitation

`git commit --no-verify` bypasses every local Git hook. Use a server-side `pre-receive` hook or CI check when a hard guarantee is required.

## Files

- `secrets_guard` — hook
- `secrets_guard.toml` — rules
- `secrets_guard.ignore` — empty ignore file
- `install` — symlink installer
