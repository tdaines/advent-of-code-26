package main

import "core:fmt"
import "core:time"

import "days/day01"
import "days/day02"
import "days/day03"
import "days/day04"

Day :: struct {
	part1, part2: proc(input: string) -> int,
	input:        string,
}

DAYS := [?]Day {
	{day01.part1, day01.part2, day01.INPUT},
	{day02.part1, day02.part2, day02.INPUT},
	{day03.part1, day03.part2, day03.INPUT},
	{day04.part1, day04.part2, day04.INPUT},
}

main :: proc() {

	for _, i in DAYS {
		run_day(i + 1)
	}

}

run_day :: proc(n: int) {
	day := DAYS[n - 1]
	start := time.tick_now()
	answer := day.part1(day.input)
	duration := time.tick_since(start)

	fmt.printfln("Day %02d - Part 1: %v (%v)", n, answer, duration)

	start = time.tick_now()
	answer = day.part2(day.input)
	duration = time.tick_since(start)

	fmt.printfln("Day %02d - Part 2: %v (%v)", n, answer, duration)

	free_all(context.temp_allocator)
}