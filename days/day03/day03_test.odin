package day03

import "core:testing"

ONE_SQUARE_EXAMPLES :: [?]string {
	```
    #...#
    .....
    .....
    .....
    #...#
    ```,
	```
    .#..#
    .....
    .....
    .#..#
    .....
    ```,
	```
    .....
    .....
    .##..
    .##..
    .....
    ```,
	```
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    ```,
}

TWO_SQUARES_EXAMPLES :: [?]string {
	```
    #..#
    .##.
    .##.
    #..#
    ```,
	```
    #...#
    .....
    ..#.#
    .....
    #.#.#
    ```,
	```
    #...#..
    .......
    ..#...#
    .......
    #...#..
    .......
    ..#...#
    ```,
	```
    .##..
    .##.#
    .....
    #.##.
    ..##.
    ```,
}

FIVE_SQUARE_EXAMPLE :: ```
    #.#.#
    .....
    #.#.#
    .....
    #.#.#
    ```

THIRTY_SQUARE_EXAMPLE :: ```
    #####
    #####
    #####
    #####
    #####
    ```

@(test)
test_part1_one_square_examples :: proc(t: ^testing.T) {
	for example in ONE_SQUARE_EXAMPLES {
		testing.expect_value(t, part1(example), 1)
	}
}

@(test)
test_part1_two_squares_examples :: proc(t: ^testing.T) {
	for example in TWO_SQUARES_EXAMPLES {
		testing.expect_value(t, part1(example), 2)
	}
}

@(test)
test_part1_multiple_squares_examples :: proc(t: ^testing.T) {
	testing.expect_value(t, part1(FIVE_SQUARE_EXAMPLE), 5)
	testing.expect_value(t, part1(THIRTY_SQUARE_EXAMPLE), 30)
}

ONE_SQUARE_ROTATED_EXAMPLES :: [?]string {
	```
    #...#
    .....
    .....
    .....
    #...#
    ```,
	```
    .#...
    ....#
    .....
    #....
    ...#.
    ```,
	```
    ..#..
    .....
    #...#
    .....
    ..#..
    ```,
	```
    ....#..
    .......
    #......
    .......
    ......#
    .......
    ..#....
    ```,
}

SIX_SQUARE_ROTATED_EXAMPLES :: [?]string {
	```
    #..#..#
    .......
    .......
    #..#..#
    .......
    .......
    #..#..#
    ```,
	```
    ..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..
    ```,
}

FIVE_SQUARE_ROTATED_EXAMPLE :: ```
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#
    ```

FILLED_MAP_ROTATED_EXAMPLE :: ```
    #######
    #######
    #######
    #######
    #######
    #######
    #######
    ```

@(test)
test_part2_one_square_rotated_examples :: proc(t: ^testing.T) {
	for example in ONE_SQUARE_ROTATED_EXAMPLES {
		testing.expect_value(t, part2(example), 1)
	}
}

@(test)
test_part2_six_square_rotated_examples :: proc(t: ^testing.T) {
	for example in SIX_SQUARE_ROTATED_EXAMPLES {
		testing.expect_value(t, part2(example), 6)
	}
}

@(test)
test_part2_multiple_squares_rotated_examples :: proc(t: ^testing.T) {
	testing.expect_value(t, part2(FIVE_SQUARE_ROTATED_EXAMPLE), 5)
	testing.expect_value(t, part2(FILLED_MAP_ROTATED_EXAMPLE), 196)
}
