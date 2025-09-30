# Project TODO

## Immediate Setup
- [ ] Initialize git repo (`git init`, add remote).
- [ ] Ensure Bash ≥ 5.x is available locally (`brew install bash`).
- [ ] Install tooling (`brew install shellcheck shfmt bats-core just`).
- [ ] Run `just deps` to confirm dependencies.
- [ ] Install pre-commit hooks (`pre-commit install`).

## Project Personalization
- [ ] Rename `bin/app.sh` and update references (Makefile/justfile, tests).
- [ ] Update script metadata (description, version, author info in README).
- [ ] Configure `.env` from `.env.example` if environment variables are needed.
- [ ] Adjust `lib/utils.sh` logging paths/messages for your project.

## Validation
- [ ] Run `just fmt` (shfmt) and `just lint` (shellcheck) until clean.
- [ ] Run `just test` to ensure Bats suite passes on macOS.
- [ ] Execute the CLI manually (`./bin/app.sh greet --name YOUR_NAME`).
- [ ] Execute CI workflow locally (e.g., `act`) or via GitHub to confirm cross-platform.

## Documentation & Workflow
- [ ] Complete `templates/project-kickoff-checklist.md`.
- [ ] Write first thin slice using `templates/thin-slice-plan-template.md`.
- [ ] Use `docs/prompts/ai-prompt-bash.txt` to drive initial AI session.
- [ ] Append session recap to `docs/ai-sessions.md` each time.
- [ ] Review `docs/workflows/bash.md` before advancing stages.

## Optional Enhancements
- [ ] Add Homebrew formula or install script.
- [ ] Publish Docker/Nix environment for parity.
- [ ] Integrate analytics or additional logging (Syslog, Datadog, etc.).
- [ ] Wire tasks into GitHub Actions release packaging.
