package day03

import "core:strings"

INPUT :: #load("input.txt", string)
TREE :: '#'

part1 :: proc(input: string) -> int {
	lines := strings.split_lines(input)
	defer delete(lines)

	count := 0

	for r := 0; r < len(lines); r += 1 {
		for c := 0; c < len(lines[r]); c += 1 {
			if lines[r][c] == TREE {
				count += search_for_squares(lines, row = r, col = c)
			}
		}
	}

	return count
}

part2 :: proc(input: string) -> int {
	lines := strings.split_lines(input)
	defer delete(lines)

	count := 0

	for r := 0; r < len(lines); r += 1 {
		for c := 0; c < len(lines[r]); c += 1 {
			if lines[r][c] == TREE {
				count += search_for_squares(lines, row = r, col = c)
				count += search_for_rotated_squares(lines, row = r, col = c)
			}
		}
	}

	return count
}

search_for_squares :: proc(lines: []string, row, col: int) -> int {
	num_found := 0
	// found a TREE at lines[row][col],
	// find any and all squares where [rol][col] is top-left corner

	// look for a TREE forming the top-right of the square
	for c := col + 1; c < len(lines[row]); c += 1 {
		if lines[row][c] == TREE {
			if is_square(lines, row, col, c - col) {
				num_found += 1
			}
		}
	}

	return num_found
}

search_for_rotated_squares :: proc(lines: []string, row, col: int) -> int {
	num_found := 0
	// found a TREE at lines[row][col],
	// find any and all squares where [rol][col] is top-left corner

	// look for a TREE forming the top-right of the square.
	// start one row down because we are looking for rotated squares
	for r := row + 1; r < len(lines); r += 1 {
		for c := col + 1; c < len(lines[r]); c += 1 {
			if lines[r][c] == TREE {
				if is_square(lines, row, col, c - col, r - row) {
					num_found += 1
				}
			}
		}
	}

	return num_found
}

is_square :: proc(lines: []string, row, col, width: int, rotation: int = 0) -> bool {
	top_left_r := row
	top_left_c := col

	top_right_r := row + rotation
	top_right_c := col + width

	bot_right_r := row + width + rotation
	bot_right_c := col + width - rotation

	bot_left_r := row + width
	bot_left_c := col - rotation

	// bounds check the square
	min_r := min(top_left_r, top_right_r, bot_right_r, bot_left_r)
	if min_r < 0 {
		return false
	}

	max_r := max(top_left_r, top_right_r, bot_right_r, bot_left_r)
	if max_r >= len(lines) {
		return false
	}

	min_c := min(top_left_c, top_right_c, bot_right_c, bot_left_c)
	if min_c < 0 {
		return false
	}

	max_c := max(top_left_c, top_right_c, bot_right_c, bot_left_c)
	if max_c >= len(lines[0]) {
		return false
	}

	// check for trees at the corners
	if lines[top_left_r][top_left_c] == TREE &&
	   lines[top_right_r][top_right_c] == TREE &&
	   lines[bot_right_r][bot_right_c] == TREE &&
	   lines[bot_left_r][bot_left_c] == TREE {
		return true
	}

	return false
}
