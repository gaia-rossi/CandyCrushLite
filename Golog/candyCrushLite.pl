/*
    Candy crush lite domain for INDIGOLOG 
*/

:- dynamic controller/1.
:- discontiguous
    position/1,
    candy/1,
    flavor/1,
    fun_fluent/1,
    rel_fluent/1,
    proc/2,
    causes_true/3,
    causes_false/3.

% There is nothing to do caching on (required because cache/1 is static)
cache(_) :- fail.

/* DOMAINS-SORTS AVAILABLE */
%typing
position(_).
candy(_).
flavor(_).

% cells of the grid
position(pos(0,0)). position(pos(0,1)). position(pos(0,2)).
position(pos(1,0)). position(pos(1,1)). position(pos(1,2)).
position(pos(2,0)). position(pos(2,1)). position(pos(2,2)).

% candies
candy(c0). candy(c1). candy(c2). candy(c3). 
candy(c4). candy(c5). candy(c6). candy(c7). 
candy(c8).

% flavors
flavor(orange). flavor(strawberry).
flavor(watermelon). flavor(lemon).

% horizontal neighbors
h_neighbor(pos(0,0), pos(0,1)). h_neighbor(pos(0,1), pos(0,2)).
h_neighbor(pos(1,0), pos(1,1)). h_neighbor(pos(1,1), pos(1,2)).
h_neighbor(pos(2,0), pos(2,1)). h_neighbor(pos(2,1), pos(2,2)).
% horizontal, symmetric
h_neighbor(pos(0,1), pos(0,0)). h_neighbor(pos(0,2), pos(0,1)). 
h_neighbor(pos(1,1), pos(1,0)). h_neighbor(pos(1,2), pos(1,1)). 
h_neighbor(pos(2,1), pos(2,0)). h_neighbor(pos(2,2), pos(2,1)). 
% vertical neighbours
v_neighbor(pos(0,0), pos(1,0)). v_neighbor(pos(1,0), pos(2,0)). 
v_neighbor(pos(0,1), pos(1,1)). v_neighbor(pos(1,1), pos(2,1)). 
v_neighbor(pos(0,2), pos(1,2)). v_neighbor(pos(1,2), pos(2,2)).
% vertical, symmetric
v_neighbor(pos(1,0), pos(0,0)). v_neighbor(pos(2,0), pos(1,0)). 
v_neighbor(pos(1,1), pos(0,1)). v_neighbor(pos(2,1), pos(1,1)). 
v_neighbor(pos(1,2), pos(0,2)). v_neighbor(pos(2,2), pos(1,2)). 


% static predicates
% h_neighbor(P1, P2):- position(P1), position(P2).
% v_neighbor(P1, P2):- position(P1), position(P2).
has_flavor(C, F):- candy(C), flavor(F).

% Neighbor definition (already present, keep it)
neighbor(P1, P2) :- h_neighbor(P1, P2).
neighbor(P1, P2) :- v_neighbor(P1, P2).

% Manhattan distance between two positions
dist(pos(X1,Y1), pos(X2,Y2), D) :-
    DX is abs(X1 - X2),
    DY is abs(Y1 - Y2),
    D is DX + DY.

% True if P2 is a neighbor of P1 and closer to Target
closer(P1, P2, Target) :-
    neighbor(P1, P2),
    dist(P1, Target, D1),
    dist(P2, Target, D2),
    D2 < D1.

/*  FLUENTS and CAUSAL LAWS */ 
% dynamic predicates
%   functional fluents

%   relational fluents 
rel_fluent(robot_at(P)):- position(P).
causes_true(move(_, To), robot_at(To), true).
causes_false(move(From, _), robot_at(From), true).
causes_true(swap(_, _, _, P2), robot_at(P2), true).
causes_false(swap(_, _, P1, _), robot_at(P1), true).

rel_fluent(candy_at(C, P)):- candy(C), position(P).
causes_true(swap(C1, _, _, P2), candy_at(C1, P2), true).
causes_true(swap(_, C2, P1, _), candy_at(C2, P1), true).
causes_true(refill_grid(List), candy_at(C,P), member((C, _, P), List)).
causes_false(swap(C1, _, P1, _), candy_at(C1, P1), true).
causes_false(swap(_, C2, _, P2), candy_at(C2, P2), true).
causes_false(detect_match(C1, _, _, _, P1, _, _), candy_at(C1, P1), true).
causes_false(detect_match(_, C2, _, _, _, P2, _), candy_at(C2, P2), true).
causes_false(detect_match(_, _, C3, _, _, _, P3), candy_at(C3, P3), true).


rel_fluent(matched(C1, C2, C3)):- candy(C1), candy(C2), candy(C3).
causes_true(detect_match(C1, C2, C3, _, _, _, _), matched(C1, C2, C3), true).

rel_fluent(has_flavor(C, F)) :- candy(C), flavor(F).
causes_true(refill_grid(List), has_flavor(C,F), member((C, F, _), List)).
causes_false(detect_match(C1, _, _, F, _, _, _), has_flavor(C1,F), true).
causes_false(detect_match(_, C2, _, F, _, _, _), has_flavor(C2,F), true).
causes_false(detect_match(_, _, C3, F, _, _, _), has_flavor(C3,F), true).

rel_fluent(free(P)):- position(P).
causes_true(detect_match(_, _, _, _, P, _, _), free(P), true).
causes_true(detect_match(_, _, _, _, _, P, _), free(P), true).
causes_true(detect_match(_, _, _, _, _, _, P), free(P), true).
causes_false(refill_grid(List), free(P), member((_, _, P), List)).

rel_fluent(new_candies). 
causes_true(refill_grid(_), new_candies, true).  

/*  ACTIONS and PRECONDITIONS*/
prim_action(move(From, To)) :- position(From), position(To).
poss(move(From, To), and(robot_at(From), or(v_neighbor(From, To), h_neighbor(From, To)))).

prim_action(swap(C1, C2, P1, P2)) :- candy(C1), candy(C2), position(P1), position(P2).
poss(swap(C1, C2, P1, P2), and(
                              and(candy_at(C1, P1), candy_at(C2, P2)),
                              and(or(v_neighbor(P1, P2), h_neighbor(P1, P2)),
                                  robot_at(P1))
                              )).

prim_action(detect_match(C1, C2, C3, F, P1, P2, P3)) :- candy(C1), candy(C2), candy(C3), flavor(F), position(P1), position(P2), position(P3).
poss(detect_match(C1, C2, C3, F, P1, P2, P3), and(
                                                and(
                                                  and(has_flavor(C1, F), has_flavor(C2, F)),
                                                  and(
                                                    and(has_flavor(C3, F), candy_at(C1, P1)),
                                                    and(candy_at(C2, P2), candy_at(C3, P3))
                                                  )
                                                ),
                                                and(
                                                  and(or(and(v_neighbor(P1, P2), v_neighbor(P2, P3)),
                                                          and(h_neighbor(P1, P2), h_neighbor(P2, P3))),
                                                      neg(C1 = C2)
                                                  ),
                                                  and(neg(C1 = C3), neg(C2 = C3))
                                                )
)).

/* EXOGENOUS ACTIONS */
exog_action(refill_grid(List)) :-
    % List is of form [(Candy, Flavor, Position), ...]
    forall(member((C,F,P), List), (candy(C), flavor(F), position(P))).

prim_action(Act) :- exog_action(Act).

poss(refill_grid(_), some([p], free(p))).

/* INITIAL STATE */
initially(robot_at(pos(1,1)), true).
initially(robot_at(P), false) :- position(P), \+ initially(robot_at(P), true).

initially(candy_at(c0, pos(0,0)), true). initially(candy_at(c1, pos(0,1)), true).
initially(candy_at(c2, pos(0,2)), true). initially(candy_at(c3, pos(1,0)), true).
initially(candy_at(c4, pos(1,1)), true). initially(candy_at(c5, pos(1,2)), true). 
initially(candy_at(c6, pos(2,0)), true). initially(candy_at(c7, pos(2,1)), true).
initially(candy_at(c8, pos(2,2)), true). 
initially(candy_at(C, P), false) :- candy(C), position(P), \+ initially(candy_at(C, P), true).

initially(matched(C1, C2, C3), false) :- candy(C1), candy(C2), candy(C3).

initially(has_flavor(c0, lemon), true). initially(has_flavor(c1, orange), true).
initially(has_flavor(c2, watermelon), true). initially(has_flavor(c3, orange), true). 
initially(has_flavor(c4, lemon), true). initially(has_flavor(c5, watermelon), true).
initially(has_flavor(c6, orange), true). initially(has_flavor(c7, watermelon), true). 
initially(has_flavor(c8, lemon), true). 
initially(has_flavor(C, F), false) :- candy(C), flavor(F), \+ initially(has_flavor(C, F), true).

initially(new_candies, true).
initially(free(P), false) :- position(P).
/* Abbreviations and additional definitions */

% Move one step closer to the target
proc(move_closer(Target),
  pi([x, y], [
    ?(robot_at(x)),
    ?(closer(x, y, Target)),
    move(x, y)
  ])
).

% Go to a target position by repeatedly moving closer
proc(go_to_position(P),
  while(neg(robot_at(P)),
    move_closer(P)
  )
).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Non reactive controller
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
proc(control(dumb), go_to_position(pos(2,2))).


/* helpers for detecting a match*/
proc(triple(P1, P2, P3),
  or(
    and(h_neighbor(P1, P2), h_neighbor(P2, P3)),
    and(v_neighbor(P1, P2), v_neighbor(P2, P3))
  )
).

proc(matching(P1, P2, P3),
  and(
    triple(P1, P2, P3),
    some([c1, c2, c3, f],
      and(
        and(
          and(candy_at(c1, P1), candy_at(c2, P2)),
          and(
            and(candy_at(c3, P3), has_flavor(c1, f)),
            and(
              and(neg(c1 = c2), neg(c2 = c3)),
              neg(c1 = c3)
            )
            )
        ),
        and(has_flavor(c2, f), has_flavor(c3, f))
      )
    )
  )
).

proc(flavor_of_pos(P, F),
  some([c], and(candy_at(c, P), has_flavor(c, F)))
).

proc(potential_match(P, C, Ps, Cs),
  and(
    and(neighbor(P, Ps), candy_at(C, P)),
    and(candy_at(Cs, Ps),
      some([f, a, b],
        and(
          and(
            and(has_flavor(Cs, f), flavor_of_pos(a, f)),
            and(flavor_of_pos(b, f), or(triple(P, a, b), or(triple(a, P, b), triple(a, b, P))))
          ),
          and(
            and(position(a), position(b)),
            and(neg(a = b), and(neg(P = a), and(neg(P = b), and(neg(a = Ps), neg(b = Ps)))))
          )
        )
      )
    )
  )
).

proc(one_match,[
  if(neg(some([p1, p2, p3], matching(p1, p2, p3))),
    pi([p, c, ca, pa],[
      ?(potential_match(p, c, pa, ca)),
      ?(and(
          and(candy_at(ca, pa), candy_at(c, p)),
          neighbor(p, pa)
        )),
      go_to_position(pa),
      swap(ca, c, pa, p)
    ]
    ),
    []
  ),
  pi([c1, c2, c3, f, p1, p2, p3], [
    ?(and(
        and(candy_at(c1, p1), candy_at(c2, p2)),
        and(candy_at(c3, p3),matching(p1, p2, p3))
    )),
    ?(and(has_flavor(c1, f), and(has_flavor(c2, f), has_flavor(c3, f)))),
    detect_match(c1, c2, c3, f, p1, p2, p3)
    ])
  ]
).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  NON Reactive controller
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
proc(control(candy_crush_non_reactive),
  while(some([c,p], candy_at(c, p)),
    one_match
  )
).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Reactive controller
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
proc(control(candy_crush_reactive),
    [prioritized_interrupts([ 
      interrupt(new_candies, [
        one_match,
        unset(new_candies)]),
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
