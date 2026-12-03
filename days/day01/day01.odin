package day01

import "core:slice"
import "core:strconv"
import "core:strings"

INPUT :: #load("input.txt", string)

Container :: struct {
	id:    string,
	count: int,
}

part1 :: proc(input: string) -> int {
	containers := parse_input(input)
	defer delete(containers)

	slice.sort_by(containers[:], proc(a, b: Container) -> bool {return a.count > b.count})

	top_three: [3]int
	for i in 0 ..< 3 {
		top_three[i] = strconv.parse_int(containers[i].id) or_else 0
	}

	return top_three[0] * top_three[1] * top_three[2]
}

part2 :: proc(input: string) -> int {
	containers := parse_input(input)
	defer delete(containers)

	slice.sort_by(containers[:], proc(a, b: Container) -> bool {return a.count < b.count})

	bottom_three: [3]int
	for i in 0 ..< 3 {
		bottom_three[i] = strconv.parse_int(containers[i].id) or_else 0
	}

	return bottom_three[0] * bottom_three[1] * bottom_three[2]
}

parse_input :: proc(input: string) -> [dynamic]Container {
	m := make(map[string]int)
	defer delete(m)

	it := input

	for line in strings.split_lines_iterator(&it) {
		m[line] += 1
	}

	containers := make([dynamic]Container, 0, len(m))
	for k, v in m {
		append(&containers, Container{id = k, count = v})
	}

	return containers
}
