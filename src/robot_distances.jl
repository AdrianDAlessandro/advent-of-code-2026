function distance_to_next_waypoint(current::Char, next::Char)::Int64
    waypoints = "roygbvroygbv"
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

export calculate_distance
