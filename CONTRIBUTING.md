# Contributing

## Requirements

- `/bin/sh` and POSIX utilities
- OpenSSH and GPG for integration checks
- ShellCheck and shfmt for optional linting

## Development

Run the test suite:

```sh
make test
```

Keep code POSIX-compatible: avoid Bash arrays, `[[ ]]`, and Bash-only builtins.
Use `mktemp_safe()` for temporary files and `confirm()` before destructive
operations. UI output belongs in `/dev/tty` or `stderr`; only return values
should be printed to stdout.

Before submitting a change, run `make test` and `make check` when the optional
lint tools are installed.
