# List recipes
default:
    @just --list

run:
    odin run . -vet

test:
    odin test . -all-packages -vet -define:ODIN_TEST_THREADS=1

# Tests then a full run
all: test run
