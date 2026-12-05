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
    testing.expect_value(t, part1(TWO_SQUARES_EXAMPLES[0]), 2)
    testing.expect_value(t, part1(TWO_SQUARES_EXAMPLES[1]), 2)
    testing.expect_value(t, part1(TWO_SQUARES_EXAMPLES[2]), 2)
    testing.expect_value(t, part1(TWO_SQUARES_EXAMPLES[3]), 2)

	// for example in TWO_SQUARES_EXAMPLES {
		// testing.expect_value(t, part1(example), 2)
	// }
}

@(test)
test_part1_multiple_squares_examples :: proc(t: ^testing.T) {
	testing.expect_value(t, part1(FIVE_SQUARE_EXAMPLE), 5)
	testing.expect_value(t, part1(THIRTY_SQUARE_EXAMPLE), 30)
}
