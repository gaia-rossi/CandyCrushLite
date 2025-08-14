#!/bin/bash
# Run all specified Fast Downward commands inside a planutils environment.
# Save readable results (time, memory, expanded nodes, etc.) to a single file.

DOMAIN="domain.pddl"
OUTPUT_FILE="results.txt"

# Problem/heuristic combinations (problem3 + hmax fixed)
runs=(
    "problem1.pddl ff"
    "problem1.pddl add"
    "problem1.pddl hmax"
    "problem2.pddl add"
    "problem2.pddl hmax"
    "problem2.pddl ff"
    "problem3.pddl ff"
    "problem3.pddl add"
    "problem3.pddl hmax"
)

# Empty old results file
> "$OUTPUT_FILE"

for run in "${runs[@]}"; do
    read -r problem heuristic <<< "$run"

    echo "====================================" >> "$OUTPUT_FILE"
    echo "Problem: $problem" >> "$OUTPUT_FILE"
    echo "Heuristic: $heuristic" >> "$OUTPUT_FILE"
    echo "------------------------------------" >> "$OUTPUT_FILE"

    # Run and append only the relevant statistics from output
    downward "$DOMAIN" "$problem" \
        --heuristic "h=${heuristic}()" \
        --search "astar(h)" \
        | grep -E "Expanded|Evaluated|Generated|Search time|Total time|Memory" >> "$OUTPUT_FILE"

    echo "" >> "$OUTPUT_FILE"
done

echo "✅ Done! Readable results saved to $OUTPUT_FILE"
