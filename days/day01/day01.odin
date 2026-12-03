package day01

import "core:strconv"
import pq "core:container/priority_queue"
import "core:fmt"
import "core:strings"

INPUT :: #load("input.txt", string)

part1 :: proc(input: string) -> int {
	some_map := parse_part1_input(input)
	defer delete(some_map)

	top_three := get_three_most_common(some_map)

	return top_three[0] * top_three[1] * top_three[2]
}

part2 :: proc(input: string) -> int {
	fmt.println("day 01 - part 02")
	return 0
}

parse_part1_input :: proc(input: string) -> map[string]int {
	m := make(map[string]int)

	it := input

	for line in strings.split_lines_iterator(&it) {
		m[line] += 1
	}

	return m
}

get_three_most_common :: proc(m: map[string]int) -> [3]int {

	Container :: struct {
		id:    string,
		count: int,
	}

    heap: pq.Priority_Queue(Container)
	pq.init(&heap,
		proc(a, b: Container) -> bool { return a.count > b.count },
		pq.default_swap_proc(Container))
	defer pq.destroy(&heap)

	for k, v in m {
		pq.push(&heap, Container{id = k, count = v})
	}

	top_three: [3]int
	for i in 0..<3 {
		top_three[i] = strconv.parse_int(pq.pop(&heap).id) or_else 0
	}

	return top_three
}
