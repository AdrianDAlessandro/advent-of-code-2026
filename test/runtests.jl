using AdventOfCode2026
using Test

data_dir = joinpath(pkgdir(AdventOfCode2026), "test/data/")

@testset "AdventOfCode2026.jl" begin
    # Day 1 tests
    @test AdventOfCode2026.product_of_three_most_common_ids(joinpath(data_dir, "day1.txt")) == 186276
    @test AdventOfCode2026.product_of_three_least_common_ids(joinpath(data_dir, "day1.txt")) == 193050

    # Day 2 tests
    @test AdventOfCode2026.calculate_distance("obbvb") == 16
    @test AdventOfCode2026.calculate_distance("roygbv") == 11
    @test AdventOfCode2026.calculate_distance("vbgyor") == 30
    @test AdventOfCode2026.calculate_distance("vvvvvv") == 35
    @test AdventOfCode2026.longest_possible_distance("rybryb") == 32
    @test AdventOfCode2026.longest_possible_distance("vrvbvg") == 33
    @test AdventOfCode2026.longest_possible_distance("groovyyoyo") == 55
    @test AdventOfCode2026.longest_possible_distance("roygbvroygbvroygbv") == 103

    # Day 3 tests
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_1.txt")) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_2.txt")) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_3.txt")) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_4.txt")) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_two_1.txt")) == 2
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_two_2.txt")) == 2
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_two_3.txt")) == 2
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_two_4.txt")) == 2
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_five.txt")) == 5
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_thirty.txt")) == 30
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_1.txt"), false) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_5.txt"), false) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_6.txt"), false) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_7.txt"), false) == 1
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_six_1.txt"), false) == 6
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_six_2.txt"), false) == 6
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_one_4.txt"), false) == 5
    @test AdventOfCode2026.count_squares(joinpath(data_dir, "day3_196.txt"), false) == 196

    # Day 4 tests
    @test AdventOfCode2026.total_required_instructions(joinpath(data_dir, "day4.txt")) == 16
    @test AdventOfCode2026.smallest_possible_instruction("rgbrgbrgbr") == "rgb"
    @test AdventOfCode2026.smallest_possible_instruction("?rv") == "vr"
    @test AdventOfCode2026.smallest_possible_instruction("o??v???y") == "oryvr"
    @test AdventOfCode2026.smallest_possible_instruction("??bg?v??") == "rvbg"
    @test AdventOfCode2026.smallest_possible_instruction("??b?????") == "b"
    @test AdventOfCode2026.smallest_possible_instruction("???") == "r"
    @test AdventOfCode2026.total_required_instructions(joinpath(data_dir, "day4_2.txt"), true) == 16

    # Day 5 tests
    @test AdventOfCode2026.sum_all_possible_numbers("[9] [*9] [/2] [1->9] [oct] [bksp]") == 4268
    @test AdventOfCode2026.sum_all_possible_numbers("[9] [*9] [/2] [1->9] [oct] [bksp]", false) == 35332647
end
