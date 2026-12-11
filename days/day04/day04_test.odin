package day04

import "core:testing"

@(test)
test_part1_examples :: proc(t: ^testing.T) {
    testing.expect_value(t, part1("rgbrgbrgbr"), 3)
    testing.expect_value(t, part1("?rv"), 2)
    testing.expect_value(t, part1("o??v???y"), 5)
    testing.expect_value(t, part1("??bg?v??"), 4)
    testing.expect_value(t, part1("??b?????"), 1)
    testing.expect_value(t, part1("???"), 1)

    testing.expect_value(t, part1("?rr"), 1)
    testing.expect_value(t, part1("???ro?o"), 2)
    testing.expect_value(t, part1("???rr?"), 1)
    testing.expect_value(t, part1("??b?bb"), 1)
    testing.expect_value(t, part1("b?o?y??y"), 3)
}

PART_TWO_EXAMPLE :: ```
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    ```

@(test)
test_part2_example :: proc(t: ^testing.T) {
    testing.expect_value(t, part2(PART_TWO_EXAMPLE), 16)
}