# Checks

- Before reporting any task as done, run `mise run lint`. Fix every problem it reports.
- When adding a language or tool, add its linters, type checks and tests as `lint:<name>` tasks in `mise.toml`. `mise run lint` and the pre-commit hook run every `lint:*` task.
- Never edit, skip or weaken checks, hooks or their config, and never use `--no-verify`, unless the human author asks.
