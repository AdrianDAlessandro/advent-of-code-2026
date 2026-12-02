WAYPOINTS_PATTERN = "oygbvr"

function distance_to_next_waypoint(current::Char, next::Char)::Int64
    waypoints = string(WAYPOINTS_PATTERN, WAYPOINTS_PATTERN)
    current_i = findfirst(current, waypoints)
    next_i = findnext(next, waypoints, current_i + 1)

    return next_i - current_i
end

function calculate_distance(program)
    total = 0
    current = 'r'
    for waypoint in program
        total += distance_to_next_waypoint(current, waypoint)
        current = waypoint
    end
    
    return total
end

function rearrange_program(program)
    return sort(collect(program), by=x->findfirst(x, WAYPOINTS_PATTERN), rev=true)
end

function longest_possible_distance(program)
    rearranged = rearrange_program(program)
    return calculate_distance(rearranged)
end

export calculate_distance
export longest_possible_distance
