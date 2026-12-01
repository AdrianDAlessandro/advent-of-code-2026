using AdventOfCode2026
using Test

@testset "AdventOfCode2026.jl" begin
    @test AdventOfCode2026.product_of_three_most_common_ids(joinpath(pkgdir(AdventOfCode2026), "test/data/day1.csv")) == 186276
    @test AdventOfCode2026.product_of_three_least_common_ids(joinpath(pkgdir(AdventOfCode2026), "test/data/day1.csv")) == 193050
end
