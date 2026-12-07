# List recipes
default:
    @just --list

run:
    odin run . -vet -strict-style

test:
    odin test . -all-packages -vet -strict-style -define:ODIN_TEST_THREADS=1

# Tests then a full run
all: test run
