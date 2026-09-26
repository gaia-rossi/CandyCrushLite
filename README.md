# CandyCrushLite

A simplified Candy Crush, modeled and solved with two symbolic AI approaches: **Golog/IndiGolog** (reactive/non-reactive controller) and **PDDL** (classical planning with Fast Downward).

## Structure

```
Golog/
├── candyCrushLite.pl   # Domain: fluents, actions, procedures, controllers
└── main.pl             # IndiGolog entry point / simulation setup

PDDL/
├── domain.pddl          # STRIPS domain (move, swap, detect_match)
├── problem1-3.pddl      # Instances of increasing grid size
├── commands.sh          # Runs Fast Downward on all problems/heuristics/searches
└── results.txt          # Plans, costs, expanded nodes, time, memory
```

## Domain

A robot moves on a grid of candies, each with a flavor. It can swap adjacent candies; three same-flavor candies aligned in a row/column trigger a match and get removed.

- `move(From, To)` – move the robot to an adjacent cell
- `swap(C1, C2, P1, P2)` – swap two adjacent candies
- `detect_match(...)` – detect and clear a matching triple

## Golog/IndiGolog

Defines fluents (`robot_at`, `candy_at`, `has_flavor`, `free`, `matched`, `new_candies`) and controllers:
- `candy_crush_non_reactive`: repeatedly finds/creates and clears a match.
- `candy_crush_reactive`: interrupt-based, reacts to the exogenous `refill_grid` event.

## PDDL

Same domain in typed STRIPS with action costs. `commands.sh` runs Fast Downward on 3 problems × 3 heuristics (`hmax`, `add`, `ff`) × 3 search strategies (`astar`, `lazy_greedy`, `eager_greedy`), logging results to `results.txt`.

## Author

Gaia Rossi