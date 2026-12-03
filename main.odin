package main

import "core:fmt"
import "core:time"

import "days/day01"

Day :: struct {
	part1, part2: proc(input: string) -> int,
	input:        string,
}

DAYS := [?]Day {
	{day01.part1, day01.part2, day01.INPUT}
}

main :: proc() {

	for _, i in DAYS {
		run_day(i + 1)
	}

}

run_day :: proc(n: int) {
	day := DAYS[n - 1]
	start := time.tick_now()

	p1 := day.part1(day.input)
	p2 := day.part2(day.input)

	duration := time.tick_since(start)

	fmt.printfln("Day %02d: %v | %v (%v)", n, p1, p2, duration)
	free_all(context.temp_allocator)
}