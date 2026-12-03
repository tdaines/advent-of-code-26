package day01

import "core:testing"

EXAMPLE :: ```
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    ```

@(test)
test_part1_example :: proc(t: ^testing.T) {
	testing.expect_value(t, part1(EXAMPLE), 186276)
}

@(test)
test_part2_example :: proc(t: ^testing.T) {
	testing.expect_value(t, part2(EXAMPLE), 193050)
}
