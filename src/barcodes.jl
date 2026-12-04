function smallest_possible_instruction(line)
    if isempty(line)
        return ""
    end

    for instruction_length in 1:length(line)
        instruction = fill('?', instruction_length)
        valid = true

        for (position, colour) in enumerate(line)
            colour == '?' && continue

            slot = mod1(position, instruction_length)
            if instruction[slot] == '?'
                instruction[slot] = colour
            elseif instruction[slot] != colour
                valid = false
                break
            end
        end

        if valid
            return join(colour == '?' ? 'r' : colour for colour in instruction)
        end
    end

    error("Could not find an instruction for the barcode")
end

function total_required_instructions(filename, part2=false)
    barcode_lines = readlines(filename)
    if part2
        barcode_lines = [join(barcode_lines)]
    end

    total = 0
    for line in barcode_lines
        total += length(smallest_possible_instruction(line))
    end

    return total
end

export total_required_instructions
export smallest_possible_instruction
