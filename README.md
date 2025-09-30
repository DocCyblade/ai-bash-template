# AI Bash CLI Template

Portable Bash utility starter that follows the AI workflow playbook. Includes guardrails (`set -euo pipefail`), linting, formatting, tests, and docs wired into your solo AI workflow.

## Quick Start
1. `git init` (or clone) and create your remote.
2. Ensure Bash ≥ 5.x is available (`brew install bash`).
3. Install tooling: `brew install shellcheck shfmt bats-core just` (or equivalent).
4. Run `just deps` to verify dependencies and bootstrap environment.
5. Execute `just lint`, `just test`, `just run -- --help` to validate everything.

## Project Layout
- `bin/app.sh` – main executable script.
- `lib/utils.sh` – reusable helpers (logging, error handling).
- `tests/test_app.bats` – smoke tests using Bats.
- `docs/` – AI workflow, prompts, and session log.
- `templates/` – checklists for kickoff, thin slices, releases.
- `justfile` – common tasks (`fmt`, `lint`, `test`, `package`).

## Workflow References
- Bash workflow guide: [`docs/workflows/bash.md`](docs/workflows/bash.md)
- Kickoff prompt: [`docs/prompts/ai-prompt-bash.txt`](docs/prompts/ai-prompt-bash.txt)
- Session recap: [`docs/prompts/ai-prompt-session-recap.txt`](docs/prompts/ai-prompt-session-recap.txt)
- Checklist index: [`docs/templates.md`](docs/templates.md)

## Next Steps
- Rename the script/package to your project name.
- Update metadata in `README.md`, `TODO.md`, and CI to match your setup.
- Complete kickoff + thin-slice templates before first AI session.
- Log AI sessions in `docs/ai-sessions.md` and keep TODO current.
