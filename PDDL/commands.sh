#!/bin/bash
# Run A*, Lazy Greedy Best-First Search, and Eager Greedy Best-First Search
# with multiple heuristics and problems in Fast Downward via planutils.
# Save readable results (time, memory, expanded nodes, etc.) to a single file.

DOMAIN="domain.pddl"
OUTPUT_FILE="results.txt"

# Search strategies
searches=(
    "astar(h)"
    "lazy_greedy([h])"
    "eager_greedy([h])"
)

# Problem/heuristic combinations
runs=(
    "problem1.pddl hmax"
    "problem1.pddl add"
    "problem1.pddl ff"
    "problem2.pddl hmax"
    "problem2.pddl add"
    "problem2.pddl ff"    
    "problem3.pddl hmax"
    "problem3.pddl add"
    "problem3.pddl ff"
)



# Empty old results file
> "$OUTPUT_FILE"

for run in "${runs[@]}"; do
    read -r problem heuristic <<< "$run"

    for search in "${searches[@]}"; do
        echo "====================================" >> "$OUTPUT_FILE"
        echo "Problem: $problem" >> "$OUTPUT_FILE"
        echo "Heuristic: $heuristic" >> "$OUTPUT_FILE"
        echo "Search: $search" >> "$OUTPUT_FILE"
        echo "------------------------------------" >> "$OUTPUT_FILE"

        # Remove any old plan before running
        rm -f sas_plan

        # Run planner and log statistics
        downward "$DOMAIN" "$problem" \
            --heuristic "h=${heuristic}()" \
            --search "$search" \
            | grep -E "Plan length|Plan cost|Expanded|Evaluated|Generated|Search time|Peak memory" >> "$OUTPUT_FILE"

        # Append plan content if generated
        if [[ -f sas_plan ]]; then
            echo "Plan content:" >> "$OUTPUT_FILE"
            cat sas_plan >> "$OUTPUT_FILE"
        else
            echo "No plan found." >> "$OUTPUT_FILE"
        fi

        echo "" >> "$OUTPUT_FILE"
    done
done

echo "✅ Done! Results (including plans) saved to $OUTPUT_FILE"
