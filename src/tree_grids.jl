function read_tree_map(filename)
    lines = readlines(filename)

    return reduce(vcat, [
        permutedims(collect(line) .== '#')
        for line in lines
    ])
end


function count_square_from_indices(tree, tree_indices)
    total_squares = 0
    for next_tree in tree_indices
        distance = next_tree - tree

        # Only grid-aligned squares
        if distance[2] != 0
            continue
        end
        corner3 = tree + CartesianIndex(0, distance[1])
        corner4 = tree + CartesianIndex(distance[1], distance[1])

        total_squares += corner3 in tree_indices && corner4 in tree_indices
    end
    return total_squares
end


function count_squares(filename)
    tree_map = read_tree_map(filename)

    total_squares = 0

    tree_indices = findall(tree_map)
    for (i, tree) in enumerate(tree_indices)
        total_squares += count_square_from_indices(tree, tree_indices[i+1:end])
    end

    return total_squares
end

export count_squares
