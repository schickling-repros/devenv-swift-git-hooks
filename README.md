# devenv git-hooks triggers Swift build

Minimal repro for macOS where enabling devenv git-hooks pulls in pre-commit, which depends on dotnet, which depends on Swift.

## Steps

```bash
direnv allow
direnv reload
```

Observed: `devenv` queues a `swift-5.10.1-dev` build while configuring the shell.

## Expected

Enabling git-hooks should not require Swift to build on macOS.
