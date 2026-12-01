using AdventOfCode2026
using Test

@testset "AdventOfCode2026.jl" begin
    @test AdventOfCode2026.product_of_three_most_common_ids("data/day1.csv") == 186276
end
