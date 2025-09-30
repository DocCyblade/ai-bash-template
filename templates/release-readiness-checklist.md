# Release Readiness Checklist

Run through this before sharing scripts or publishing open source.

## Product & UX
- [ ] Usage instructions in README and `--help`
- [ ] Example commands / screenshots verified
- [ ] Configuration options documented with defaults

## Quality
- [ ] Automated tests passing (Bats, integration)
- [ ] Manual QA for critical workflows completed
- [ ] Performance / latency / cost within targets

## Compliance & Safety
- [ ] Licensing for dependencies reviewed
- [ ] Security review (secrets, sensitive data) complete
- [ ] Risk mitigations/guardrails validated (`--dry-run`, confirmations)

## Operations
- [ ] Logging/metrics hooks in place (if applicable)
- [ ] Rollback or disable plan documented
- [ ] Support notes or troubleshooting section added

## Packaging & Distribution
- [ ] Version bumped and tagged
- [ ] Artifacts packaged (tarball, Homebrew formula, installer)
- [ ] Release notes / changelog updated
- [ ] Distribution channels prepared (Homebrew tap, `curl | bash`, GitHub Release)

## Follow-Up
- [ ] Session recap logged with open questions
- [ ] Next slice or maintenance tasks captured in backlog
