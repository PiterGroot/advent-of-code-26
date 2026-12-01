package main

import "core:fmt"
import "core:strings"
import "core:time"

// Puzzle input is embedded at compile time, so it works no matter which
// folder the program is run or debugged from. Edit the .txt, then re-run.
// The "build + run (example)" task passes -define:EXAMPLE=true.
USE_EXAMPLE :: #config(EXAMPLE, false)
INPUT       :: #load("example.txt", string) when USE_EXAMPLE else #load("input.txt", string)

main :: proc() {
	when USE_EXAMPLE {
		fmt.println("(using example.txt)")
	}

	start := time.now()
	p1 := part1(INPUT)
	fmt.printfln("Part 1: %v  (%v)", p1, time.since(start))

	start = time.now()
	p2 := part2(INPUT)
	fmt.printfln("Part 2: %v  (%v)", p2, time.since(start))
}

part1 :: proc(input: string) -> int {
	result := 0

	s := input
	for raw in strings.split_lines_iterator(&s) {
		line := strings.trim_right(raw, "\r") // tolerate Windows line endings
		if len(line) == 0 do continue

		// TODO: solve part 1
	}

	return result
}

part2 :: proc(input: string) -> int {
	result := 0

	s := input
	for raw in strings.split_lines_iterator(&s) {
		line := strings.trim_right(raw, "\r")
		if len(line) == 0 do continue

		// TODO: solve part 2
	}

	return result
}
