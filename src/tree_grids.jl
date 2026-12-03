function read_tree_map(filename)
    lines = readlines(filename)

    return reduce(vcat, [
        permutedims(collect(line) .== '#')
        for line in lines
    ])
end

function count_squares_for_tree(tree_map)
    count = 0

    for idx in findall(tree_map[:,1])
        if idx == 1
            continue
        end
        if idx > size(tree_map, 2)
            continue
        end

        # count += idx in findall(tree_map[1,:]) # This is rectangles
        count += tree_map[1,idx] && tree_map[idx,idx]
    end

    return count
end

function count_squares(filename)
    tree_map = read_tree_map(filename)

    total_squares = 0

    for i in axes(tree_map, 1)
        if i == size(tree_map, 1)
            continue
        end
        for j in axes(tree_map, 2)
            if j == size(tree_map, 2)
                continue
            end

            if tree_map[i,j]
                total_squares += count_squares_for_tree(tree_map[i:end, j:end])
            end
        end
    end

    return total_squares
end

export count_squares
