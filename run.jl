using AdventOfCode2026

println("# Advent of Code 2026\n")

# Day 1
day1_part1 = product_of_three_most_common_ids("data/day1.txt")
day1_part2 = product_of_three_least_common_ids("data/day1.txt")

println("## Day 1")
println(" - Part 1: ", day1_part1)
println(" - Part 2: ", day1_part2)

# Day 2
day2_part1 = calculate_distance(readline("data/day2.txt"))
day2_part2 = longest_possible_distance(readline("data/day2.txt"))

println("## Day 2")
println(" - Part 1: ", day2_part1)
println(" - Part 1: ", day2_part2)

# Day 3
day3_part1 = count_squares("data/day3.txt")
day3_part2 = count_squares("data/day3.txt", false)

println("## Day 3")
println(" - Part 1: ", day3_part1)
println(" - Part 2: ", day3_part2)

# Day 4
day4_part1 = total_required_instructions("data/day4.txt")
day4_part2 = total_required_instructions("data/day4.txt", true)

println("## Day 4")
println(" - Part 1: ", day4_part1)
println(" - Part 2: ", day4_part2)

# Day 5
day5_part1 = sum_all_possible_numbers(readline("data/day5.txt"))
day5_part2 = sum_all_possible_numbers(readline("data/day5.txt"), false)

println("## Day 5")
println(" - Part 1: ", day5_part1)
println(" - Part 1: ", day5_part2)
