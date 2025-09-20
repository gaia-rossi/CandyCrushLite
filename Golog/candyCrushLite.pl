/*
    Candy crush lite domain for INDIGOLOG 
*/

:- dynamic controller/1.
:- discontiguous
    fun_fluent/1,
    rel_fluent/1,
    proc/2,
    causes_true/3,
    causes_false/3.

% There is nothing to do caching on (required becase cache/1 is static)
cache(_) :- fail.

/* DOMAINS-SORTS AVAILABLE */
%typing
position(P).
candy(C).
flavor(F).

% cells of the grid
position(pos-0-0). position(pos-0-1). position(pos-0-2). position(pos-0-3). 
position(pos-1-0). position(pos-1-1). position(pos-1-2). position(pos-1-3).
position(pos-2-0). position(pos-2-1). position(pos-2-2). position(pos-2-3).
position(pos-3-0). position(pos-3-1). position(pos-3-2). position(pos-3-3).

% candies
candy(c0). candy(c1). candy(c2). candy(c3). 
candy(c4). candy(c5). candy(c6). candy(c7). 
candy(c8). candy(c9). candy(c10). candy(c11).
candy(c12). candy(c13). candy(c14). candy(c15).

% flavors
flavor(orange). flavor(strawberry).
flavor(watermelon). flavor(lemon).

% horizontal neighbors
h-neighbor(pos-0-0, pos-0-1). h-neighbor(pos-0-1, pos-0-2). h-neighbor(pos-0-2, pos-0-3).
h-neighbor(pos-1-0, pos-1-1). h-neighbor(pos-1-1, pos-1-2). h-neighbor(pos-1-2, pos-1-3).
h-neighbor(pos-2-0, pos-2-1). h-neighbor(pos-2-1, pos-2-2). h-neighbor(pos-2-2, pos-2-3).
h-neighbor(pos-3-0, pos-3-1). h-neighbor(pos-3-1, pos-3-2). h-neighbor(pos-3-2, pos-3-3).
% horizontal, symmetric
h-neighbor(pos-0-1, pos-0-0). h-neighbor(pos-0-2, pos-0-1). h-neighbor(pos-0-3, pos-0-2).
h-neighbor(pos-1-1, pos-1-0). h-neighbor(pos-1-2, pos-1-1). h-neighbor(pos-1-3, pos-1-2).
h-neighbor(pos-2-1, pos-2-0). h-neighbor(pos-2-2, pos-2-1). h-neighbor(pos-2-3, pos-2-2).
h-neighbor(pos-3-1, pos-3-0). h-neighbor(pos-3-2, pos-3-1). h-neighbor(pos-3-3, pos-3-2).
% vertical neighbours
v-neighbor(pos-0-0, pos-1-0). v-neighbor(pos-1-0, pos-2-0). v-neighbor(pos-2-0, pos-3-0).
v-neighbor(pos-0-1, pos-1-1). v-neighbor(pos-1-1, pos-2-1). v-neighbor(pos-2-1, pos-3-1).
v-neighbor(pos-0-2, pos-1-2). v-neighbor(pos-1-2, pos-2-2). v-neighbor(pos-2-2, pos-3-2).
v-neighbor(pos-0-3, pos-1-3). v-neighbor(pos-1-3, pos-2-3). v-neighbor(pos-2-3, pos-3-3).
% vertical, symmetric
v-neighbor(pos-1-0, pos-0-0). v-neighbor(pos-2-0, pos-1-0). v-neighbor(pos-3-0, pos-2-0).
v-neighbor(pos-1-1, pos-0-1). v-neighbor(pos-2-1, pos-1-1). v-neighbor(pos-3-1, pos-2-1).
v-neighbor(pos-1-2, pos-0-2). v-neighbor(pos-2-2, pos-1-2). v-neighbor(pos-3-2, pos-2-2).
v-neighbor(pos-1-3, pos-0-3). v-neighbor(pos-2-3, pos-1-3). v-neighbor(pos-3-3, pos-2-3).

% static predicates
% h-neighbor(P1, P2):- position(P1), position(P2).
% v-neighbor(P1, P2):- position(P1), position(P2).
has-flavor(C, F):- candy(C), flavor(F).

/*  FLUENTS and CAUSAL LAWS */ 
% dynamic predicates
%   functional fluents
fun_fluent(has-flavor(C)) :- candy(C). 

%   relational fluents 
rel_fluent(robot-at(P)):- position(P).
causes_true(move(_, To), robot-at(To), true).
causes_false(move(From, _), robot-at(From), true).
causes_true(swap(_, _, _, P2), robot-at(P2), true).
causes_false(swap(_, _, P1, _), robot-at(P1), true).

rel_fluent(candy-at(C, P)):- candy(C), position(P).
causes_true(swap(C1, _, _, P2), candy-at(C1, P2), true).
causes_true(swap(_, C2, P1, _), candy-at(C2, P1), true).
causes_false(swap(C1, _, P1, _), candy-at(C1, P1), true).
causes_false(swap(_, C2, _, P2), candy-at(C2, P2), true).
causes_false(detect_match(C1, _, _, _, P1, _, _), candy-at(C1, P1), true).
causes_false(detect_match(_, C2, _, _, _, P2, _), candy-at(C2, P2), true).
causes_false(detect_match(_, _, C3, _, _, _, P3), candy-at(C3, P3), true).

rel_fluent(matched(C1, C2, C3)):- candy(C1), candy(C2), candy(C3).
causes_true(detect_match(C1, C2, C3, _, _, _, _), matched(C1, C2, C3), true).

rel_fluent(new_candies).   
/*  ACTIONS and PRECONDITIONS*/
prim_action(move(From, To)) :- position(From), position(To).
poss(move(From, To), and(robot-at(From), or(v-neighbor(From, To), h-neighbor(From, To)))).

prim_action(detect_match(C1, C2, C3, F, P1, P2, P3)) :- candy(C1), candy(C2), candy(C3), flavor(F), position(P1), position(P2), position(P3).
poss(detect_match(C1, C2, C3, F, P1, P2, P3), and(
                                                and(
                                                  and(has-flavor(C1) = F, has-flavor(C2) = F),
                                                  and(
                                                    and(has-flavor(C3) = F, candy-at(C1, P1)),
                                                    and(candy-at(C2, P2), candy-at(C3, P3))
                                                  )
                                                ),
                                                and(
                                                  and(or(and(v-neighbor(P1, P2), v-neighbor(P2, P3)),
                                                          and(h-neighbor(P1, P2), h-neighbor(P2, P3))),
                                                      neg(C1 = C2)
                                                  ),
                                                  and(neg(C1 = C3), neg(C2 = C3))
                                                )
)).

prim_action(swap(C1, C2, P1, P2)) :- candy(C1), candy(C2), position(P1), position(P2).
poss(swap(C1, C2, P1, P2), and(
                              and(candy-at(C1, P1), candy-at(C2, P2)),
                              and(or(v-neighbor(P1, P2), h-neighbor(P1, P2)),
                                  robot-at(P1))
                              )).


/* EXOGENOUS ACTIONS */
exog_action(refill_grid(List)) :-
    % List is of form [(Candy, Flavor, Position), ...]
    forall(member((C,F,P), List), (candy(C), flavor(F), position(P))).

causes_val(refill_grid(List), new_candies, true, true).
causes_val(refill_grid(List), candy-at(C,P), true, member((C,_,P), List)).
causes_val(refill_grid(List), has-flavor(C), F, member((C,F,_), List)).

/* INITIAL STATE */
initially(robot-at(pos-0-0), true).
initially(robot-at(P), false) :- position(P), \+ initially(robot-at(P), true).

initially(candy-at(c0, pos-0-0), true). initially(candy-at(c1, pos-0-1), true).
initially(candy-at(c2, pos-0-2), true). initially(candy-at(c3, pos-1-0), true).
initially(candy-at(c4, pos-1-1), true). initially(candy-at(c5, pos-1-2), true). 
initially(candy-at(c6, pos-2-0), true). initially(candy-at(c7, pos-2-1), true).
initially(candy-at(c8, pos-2-2), true). 
initially(candy-at(C, P), false) :- candy(C), position(P), \+ initially(candy-at(C, P), true).

initially(matched(C1, C2, C3), false) :- candy(C1), candy(C2), candy(C3).

initially(has-flavor(c0), lemon). initially(has-flavor(c1), orange).
initially(has-flavor(c2), watermelon). initially(has-flavor(c3), orange). 
initially(has-flavor(c4), lemon). initially(has-flavor(c5), watermelon).
initially(has-flavor(c6), orange). initially(has-flavor(c7), watermelon). 
initially(has-flavor(c8), lemon). 

initially(new_candies, true).
/* Abbreviations and additional definitions */

% Neighbor definition (already present, keep it)
neighbor(P1, P2) :- h-neighbor(P1, P2).
neighbor(P1, P2) :- v-neighbor(P1, P2).

% Manhattan distance between two positions
dist(pos-X1-Y1, pos-X2-Y2, D) :-
    DX is abs(X1 - X2),
    DY is abs(Y1 - Y2),
    D is DX + DY.

% True if P2 is a neighbor of P1 and closer to Target
closer(P1, P2, Target) :-
    neighbor(P1, P2),
    dist(P1, Target, D1),
    dist(P2, Target, D2),
    D2 < D1.

% Move one step closer to the target
proc(move_closer(Target),
  pi([x, y], [
    ?(robot-at(x)),
    ?(closer(x, y, Target)),
    move(x, y)
  ])
).

% Go to a target position by repeatedly moving closer
proc(go_to_position(P),
  while(neg(robot-at(P)),
    move_closer(P)
  )
).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Non reactive controller
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
proc(control(dumb), go_to_position(pos-2-2)).


/* helpers for detecting a match*/
proc(triple(P1, P2, P3),
  or(
    and(h-neighbor(P1, P2), h-neighbor(P2, P3)),
    and(v-neighbor(P1, P2), v-neighbor(P2, P3))
  )
).

proc(matching(P1, P2, P3),
  and(
    triple(P1, P2, P3),
    some([c1, c2, c3, f],
      and(
        and(
          and(candy-at(c1, P1), candy-at(c2, P2)),
          and(
            and(candy-at(c3, P3), has-flavor(c1) = f),
            and(
              and(neg(c1 = c2), neg(c2 = c3)),
              neg(c1 = c3)
            )
            )
        ),
        and(has-flavor(c2) = f, has-flavor(c3) = f)
      )
    )
  )
).

proc(flavor_of_pos(P, F),
  some([c], and(candy-at(c, P), has-flavor(c) = F))
).

proc(potential_match(P, C, Ps, Cs),
  and(
    and(neighbor(P, Ps), candy-at(C, P)),
    and(candy-at(Cs, Ps),
      some([f, a, b],
        and(
          and(
            and(has-flavor(Cs) = f, flavor_of_pos(a, f)),
            and(flavor_of_pos(b, f), or(triple(P, a, b), triple(a, P, b)))
          ),
          and(
            and(neg(a = b), neg(P = a)),
            and(neg(P = b), and(neg(a = Ps), neg(b = Ps)))
          )
        )
      )
    )
  )
).

proc(one_match,[
  while(neg(some([p1, p2, p3], matching(p1, p2, p3))),
    pi([p, c, ca, pa],[
      ?(potential_match(p, c, pa, ca)),
      ?(and(
          and(candy-at(ca, pa), candy-at(c, p)),
          neighbor(p, pa)
        )),
      go_to_position(pa),
      swap(ca, c, pa, p)
    ]
    )
  ),
  pi([c1, c2, c3, _, p1, p2, p3], detect_match(c1, c2, c3, _, p1, p2, p3))
  ]
).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Reactive controller
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

proc(control(candy_crush_reactive),
    [prioritized_interrupts([ 
      interrupt(new_candies, [one_match, unset(new_candies)]),
      interrupt(neg(new_candies), ?(wait_exog_action)) 
    ])]
).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  INFORMATION FOR THE EXECUTOR
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Translations of domain actions to real actions (one-to-one)
actionNum(X, X).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% EOF
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
