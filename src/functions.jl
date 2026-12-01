function product_of_three_most_common_ids(filename)
    values = parse.(Int, eachline(filename))

    counts = Dict()
    for val in unique(values)
        counts[val] = count(==(val), values)
    end

    sorted_counts = sort(collect(counts), by=last, rev=true)

    return sorted_counts[1].first * sorted_counts[2].first * sorted_counts[3].first
end

export product_of_three_most_common_ids
