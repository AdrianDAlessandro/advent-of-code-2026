function read_tree_map(filename)
    lines = readlines(filename)

    return reduce(vcat, [
        permutedims(collect(line) .== '#')
        for line in lines
    ])
end


function count_squares_from_indices(tree, tree_indices, grid_aligned=true)
    total_squares = 0
    unused_tree_indices = copy(tree_indices)
    for next_tree in tree_indices
        displacement = next_tree - tree

        if grid_aligned && displacement[2] != 0
            return total_squares
        end
        corner3 = tree + CartesianIndex(-displacement[2], displacement[1])
        corner4 = corner3 + displacement

        if corner3 in unused_tree_indices && corner4 in unused_tree_indices
            total_squares += 1
            corner_indices = findall(x->x in [next_tree], unused_tree_indices)
            deleteat!(unused_tree_indices, corner_indices)
        end
    end
    return total_squares
end


function count_squares(filename, grid_aligned=true)
    tree_map = read_tree_map(filename)

    total_squares = 0

    tree_indices = findall(tree_map)
    for (i, tree) in enumerate(tree_indices)
        total_squares += count_squares_from_indices(
            tree,
            tree_indices[i+1:end],
            grid_aligned,
        )
    end

    return total_squares
end

export count_squares
export read_tree_map

count_squares("test/data/day3_one_7.txt", false)
