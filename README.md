# Homebrew tap

```sh
brew tap marcosalvestjr/tap
brew trust --formula marcosalvestjr/tap/dbguardian
brew install dbguardian
```

Homebrew does not load formulae from a third-party tap until you trust them.

| Formula      | Description                                                                 |
| ------------ | --------------------------------------------------------------------------- |
| `dbguardian` | Stops Claude Code from running destructive or very slow SQL. [Repository](https://github.com/MarcosAlvesTJr/dbguardian) |
