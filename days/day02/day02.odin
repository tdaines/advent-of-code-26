package day02

import "core:slice"

INPUT :: #load("input.txt", string)

Waypoint :: enum {
	R = 6,
	O = 1,
	Y = 2,
	G = 3,
	B = 4,
	V = 5,
}

part1 :: proc(input: string) -> int {
	waypoints := parse_input(input)
	defer delete(waypoints)

	return calc_distance(waypoints[:])
}

part2 :: proc(input: string) -> int {
	waypoints := parse_input(input)
	defer delete(waypoints)

	slice.sort_by(waypoints[:], proc(a, b: Waypoint) -> bool {return int(a) > int(b)})

	return calc_distance(waypoints[:])
}

parse_input :: proc(input: string) -> [dynamic]Waypoint {
	waypoints := make([dynamic]Waypoint, 0, len(input))

	for chr in input {
		switch chr {
		case 'r':
			append(&waypoints, Waypoint.R)
		case 'o':
			append(&waypoints, Waypoint.O)
		case 'y':
			append(&waypoints, Waypoint.Y)
		case 'g':
			append(&waypoints, Waypoint.G)
		case 'b':
			append(&waypoints, Waypoint.B)
		case 'v':
			append(&waypoints, Waypoint.V)
		}
	}

	return waypoints
}

calc_distance :: proc(waypoints: []Waypoint) -> int {
	current := Waypoint.R
	distance := 0

	for dest in waypoints {
		jump := int(dest) - int(current)
		if jump <= 0 {
			jump += len(Waypoint)
		}

		distance += jump
		current = dest
	}

	return distance
}
