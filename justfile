set shell := ["/bin/zsh", "-c"]

BIN := "./bin/app.sh"
SCRIPTS := "bin/*.sh lib/*.sh"

alias bootstrap := deps

default:
	@just --list

recipe deps:
	command -v shellcheck >/dev/null || echo "⚠️  Install shellcheck (brew install shellcheck)"
	command -v shfmt >/dev/null || echo "⚠️  Install shfmt (brew install shfmt)"
	command -v bats >/dev/null || echo "⚠️  Install bats-core (brew install bats-core)"
	command -v pre-commit >/dev/null || echo "⚠️  Install pre-commit (pip install pre-commit)"

recipe fmt:
	shfmt -w bin lib

recipe fmt-check:
	shfmt -d bin lib

recipe lint:
	shellcheck --severity=style --external-sources ${SCRIPTS}

recipe test:
	bats tests

recipe run *args:
	${BIN} {{args}}

recipe ci:
	just fmt-check
	just lint
	just test
