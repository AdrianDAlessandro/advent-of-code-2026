using AdventOfCode2026

println("# Advent of Code 2026\n")

# Day 1
day1_part1 = product_of_three_most_common_ids("data/day1.csv")
day1_part2 = product_of_three_least_common_ids("data/day1.csv")

println("## Day 1")
println(" - Part 1: ", day1_part1)
println(" - Part 2: ", day1_part2)
