function get_sorted_counts_from_file(filename)
    values = parse.(Int, eachline(filename))

    counts = Dict()
    for val in unique(values)
        counts[val] = count(==(val), values)
    end

    return sort(collect(counts), by=last, rev=true)
end


function product_of_three_most_common_ids(filename)
    sorted_counts = get_sorted_counts_from_file(filename)

    return sorted_counts[1].first * sorted_counts[2].first * sorted_counts[3].first
end

function product_of_three_least_common_ids(filename)
    sorted_counts = get_sorted_counts_from_file(filename)

    return sorted_counts[end].first * sorted_counts[end-1].first * sorted_counts[end-2].first
end

export product_of_three_most_common_ids
export product_of_three_least_common_ids
