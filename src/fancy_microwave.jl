function press_button(command::AbstractString, value::Int64)
    if length(command) == 1
        new_value = parse(Int, string(value, command))
    elseif command[1] == '*'
        new_value = parse(Int, command[2]) * value
    elseif command[1] == '/'
        new_value = div(value, parse(Int, command[2]))
    elseif command[2:3] == "->"
        new_value = parse(Int, replace(string(value), command[1] => command[4]))
    elseif command == "oct"
        new_value = parse(Int, string(value, base=8))
    elseif command == "bksp"
        new_value = something(tryparse(Int, string(value)[1:end-1]), 0)
    else
        error("Invalid button type: ", command)
    end

    if new_value > 9999
        return value
    end
    return new_value
end

function sum_all_possible_numbers(all_buttons, limit_to_three=true)
    all_buttons = [strip(v, ['[',']']) for v in split(all_buttons)]

    all_values = Set{Int}()
    current_values = Set([0])
    presses = 0
    while true
        next_values = Set{Int}()
        for value in current_values, button in all_buttons
            result = press_button(button, value)
            if !(result in all_values)
                push!(next_values, result)
                push!(all_values, result)
            end
        end
        current_values = next_values
        presses += 1

        if limit_to_three && presses >= 3
            break
        end
        if isempty(current_values)
            break
        end
    end
    return sum(all_values)
end

export sum_all_possible_numbers
export press_button
