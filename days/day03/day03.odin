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
                count += search_for_squares(lines, row=r, col=c)
            }
        }
    }

    return count
}

part2 :: proc(input: string) -> int {
	return 0
}

search_for_squares :: proc(lines: []string, row, col :int) -> int {
    num_found := 0
    // found a TREE at lines[row][col],
    // find any and all squares where [rol][col] is top-left corner

    // look for a TREE forming the top-right of the squarej
    for c := col + 1; c < len(lines[row]); c += 1 {
        if lines[row][c] == TREE {
            if is_square(lines, row, col, c - col) {
                num_found += 1
            }
        }
    }

    return num_found
}

is_square :: proc(lines: []string, row, col, width: int) -> bool {
    // bounds check the square

    // top-left
    if len(lines) <= row || len(lines[row]) <= col {
        return false
    }

    // top-right
    if len(lines[row]) <= col + width {
        return false
    }

    // bottom-left
    if len(lines) <= row + width {
        return false
    }

    // bottom-right
    if len(lines[row + width]) <= col + width {
        return false
    }

    // check for trees at the corners

    // top-left
    if lines[row][col] != TREE {
        return false
    }

    // top-right
    if lines[row][col + width] != TREE {
        return false
    }

    // bottom-left
    if lines[row + width][col] != TREE {
        return false
    }

    // bottom-right
    if lines[row + width][col + width] != TREE {
        return false
    }

    return true
}