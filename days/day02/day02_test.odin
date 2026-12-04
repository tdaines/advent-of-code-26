package day02

import "core:testing"

@(test)
test_part1_examples :: proc(t: ^testing.T) {
	testing.expect_value(t, part1("obbvb"), 16)
	testing.expect_value(t, part1("roygbv"), 11)
	testing.expect_value(t, part1("vbgyor"), 30)
	testing.expect_value(t, part1("vvvvvv"), 35)
}

@(test)
test_part2_examples :: proc(t: ^testing.T) {
	testing.expect_value(t, part2("rybryb"), 32)
	testing.expect_value(t, part2("vrvbvg"), 33)
	testing.expect_value(t, part2("groovyyoyo"), 55)
	testing.expect_value(t, part2("roygbvroygbvroygbv"), 103)
}
