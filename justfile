test:
    @git diff --cached --check
    @git diff --check

test-ci:
    @just test
