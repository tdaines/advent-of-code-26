package day04

import "core:strings"

INPUT :: #load("input.txt", string)
ILLEGIBLE_COLOR :: '?'

part1 :: proc(input: string) -> int {
	lines := strings.split_lines(input)
	defer delete(lines)

	count := 0

	for barcode in lines {
		count += find_min_instructions(barcode)
	}

	return count
}

part2 :: proc(input: string) -> int {
	lines := strings.split_lines(input)
	defer delete(lines)

	joined, allocated := strings.remove_all(input, "\n")
	defer if allocated do delete(joined)

	return find_min_instructions(joined)
}

find_min_instructions :: proc(barcode: string) -> int {
	// One scratch buffer per barcode, reused for every prefix length tried
	scratch := make([]u8, len(barcode))
	defer delete(scratch)

	for i := 1; i < len(barcode); i += 1 {
		if instruction_produces_every_barcode(barcode[:i], barcode, scratch) {
			return i
		}
	}

	return len(barcode)
}

// scratch must be at least len(instructions) long; its contents are overwritten
instruction_produces_every_barcode :: proc(instructions, barcode: string, scratch: []u8) -> bool {
	copied := scratch[:len(instructions)]
	copy(copied, instructions)

	for front := len(copied); front < len(barcode); front += len(instructions) {
		end := min(front + len(copied), len(barcode))
		shortened_barcode := barcode[front:end]
		if !instruction_produces_barcode(copied, shortened_barcode) {
			return false
		} else {
			merge(copied, shortened_barcode)
		}
	}

	return true
}

instruction_produces_barcode :: proc(instructions: []u8, barcode: string) -> bool {
	// len(barcode) should always be <= len(instructions)
	for i in 0..<len(barcode) {
		a, b := instructions[i], barcode[i]
		if a != ILLEGIBLE_COLOR && b != ILLEGIBLE_COLOR && a != b {
			return false
		}
	}

	return true
}

merge :: proc(instructions: []u8, barcode: string) {
	// len(barcode) should always be <= len(instructions)
	for i := 0; i < len(barcode); i += 1 {
		if instructions[i] == ILLEGIBLE_COLOR {
			instructions[i] = barcode[i]
		}
	}
}
