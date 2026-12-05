function press_button(command::AbstractString, value::Int64)
    if length(command) == 1
        return parse(Int, string(value, command))
    elseif command[1] == '*'
        return parse(Int, command[2]) * value
    elseif command[1] == '/'
        return div(value, parse(Int, command[2]))
    elseif command[2:3] == "->"
        return parse(Int, replace(string(value), command[1] => command[4]))
    elseif command == "oct"
        return parse(Int, string(value, base=8))
    elseif command == "bksp"
        return something(tryparse(Int, string(value)[1:end-1]), 0)
    end
    error("Invalid button type: ", command)
end

function sum_all_possible_numbers(all_buttons)
    all_buttons = [strip(v, ['[',']']) for v in split(all_buttons)]

    all_values = Set{Int}()
    for button1 in all_buttons
        for button2 in all_buttons
            for button3 in all_buttons
                value = press_button(button1, 0)
                push!(all_values, value)
                value = press_button(button2, value)
                push!(all_values, value)
                value = press_button(button3, value)
                push!(all_values, value)
            end
        end
    end
    return sum(all_values)
end

export sum_all_possible_numbers
export press_button
