
/*
  Complex elevator domain as per the original INDIGOLOG code

  @author Sebastian Sardina - ssardina@gmail.com  (2001-2006)
		(based on code previously written by Hector Levesque)

  This file contains 4 of the controllers from the original code
  written by Hector Levesque for the 1st INDIGOLOG version:

  1. controller(1) : (example2.pl in the original INDIGOLOG)
  The dumb controller tries without search but commits too soon

  2. controller(2) : (example2.pl in the original INDIGOLOG)
  The smart controller uses search to minimize the up-down motion

  3. controller(3) : (example3.pl in the original INDIGOLOG)
  This is the elevator that appears in the IJCAI-97 paper on ConGolog
  It uses exogenous actions for temperature, smoke, and call buttons

  4. controller(4) : (example4.pl in the original INDIGOLOG)
  This is the elevator with no exogenous events, but with sensing
  actions for each call button of the elevator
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
flavor(orange). flavor(strawberry). flavor(blueberry).
flavor(watermelon). flavor(lemon).

% static predicates
h-neighbor(P1, P2):- position(P1), position(P2).
v-neighbor(P1, P2):- position(P1), position(P2).
has-flavor(C, F):- candy(C), flavor(F).

% static predicates instantiation
has-flavor(c0, watermelon). has-flavor(c1, strawberry). has-flavor(c2, strawberry). has-flavor(c3, blueberry).
has-flavor(c4, lemon). has-flavor(c5, orange). has-flavor(c6, lemon). has-flavor(c7, watermelon).
has-flavor(c8, blueberry). has-flavor(c9, blueberry). has-flavor(c10, strawberry). has-flavor(c11, watermelon).
has-flavor(c12, watermelon). has-flavor(c13, strawberry). has-flavor(c14, lemon). has-flavor(c15, orange). 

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
v-neighbor(pos-0-3, pos-1-3). v-neighbor(pos-2-3, pos-1-3). v-neighbor(pos-3-3, pos-2-3).

/*  FLUENTS and CAUSAL LAWS */ 
% dynamic predicates
%   functional fluents
/*  EXAMPLE
  fun_fluent(floor).              % the floor the elevator is on
  causes_val(up,   floor, N, N is floor+1).
  causes_val(down, floor, N, N is floor-1).
*/
fun_fluent(robot-position). % ensures robot is always in one position at the time
causes_val(move(From, To), robot-position, To, true).
causes_val(swap(C1, C2, P1, P2), robot-position, P2, true).

fun_fluent(candy-position(C)):- candy(C). % ensure candy is always in at most one position at the time
causes_val(swap(C1, C2, P1, P2), candy-position(C1), P2, true).
causes_val(swap(C1, C2, P1, P2), candy-position(C2), P1, true).
causes_val(detect_match(C1, C2, C3, F, P1, P2, P3), candy-position(C1), none, true).
causes_val(detect_match(C1, C2, C3, F, P1, P2, P3), candy-position(C2), none, true).
causes_val(detect_match(C1, C2, C3, F, P1, P2, P3), candy-position(C3), none, true).

%   relational fluents 
rel_fluent(matched(C1, C2, C3)):- candy(C1), candy(C2), candy(C3).
causes_true(detect_match(C1, C2, C3, F, P1, P2, P3), matched(C1, C2, C3), true).

  /*  ACTIONS and PRECONDITIONS*/
%actions
prim_action(move(From, To)) :- position(From), position(To).
poss(move(From, To), and(robot-position = From, or(v-neighbor(From, To), h-neighbor(From, To)))).

% OR in indigolog?????????????????????????????????????????
prim_action(detect_match(C1, C2, C3, F, P1, P2, P3)) :- candy(C1), candy(C2), candy(C3), flavor(F), position(P1), position(P2), position(P3).
poss(detect_match(C1, C2, C3, F, P1, P2, P3), and(has-flavor(C1, F), has-flavor(C2, F), has-flavor(C3, F),
                                                    candy-position(C1) = P1, candy-position(C2) = P2, candy-position(C3) = P3,
                                                    or(and(v-neighbor(P1, P2), v-neighbor(P2, P3)),
                                                      and(h-neighbor(P1, P2), h-neighbor(P2, P3))),
                                                    neg(C1 = C2), neg(C1 = C3), neg(C2 = C3))).

prim_action(swap(C1, C2, P1, P2)) :- candy(C1), candy(C2), position(P1), position(P2).
poss(swap(C1, C2, P1, P2), and(candy-position(C1) = P1, candy-position(C2) = P2,
                                or(v-neighbor(P1, P2), h-neighbor(P1, P2)),
                                robot-position = P1)).


  /* EXOGENOUS ACTIONS */
/*exog_action(heat).            % increase temperature
exog_action(cold).            % decrease temperature
exog_action(smoke).           % smoke enters elevator
exog_action(reset).           % smoke detector alarm is reset
exog_action(on(N)) :- fl(N).  % turn on call button on floor n*/

prim_action(Act) :- exog_action(Act).
poss(Act, true) :- exog_action(Act).

  /* ABBREVIATIONS */
/*proc(too_hot, temp > 22).
proc(too_cold, temp < 16).
proc(above_floor(N), floor > N).
proc(below_floor(N), floor < N).
proc(pending_floor(N), light(N)).
proc(some_pending, some(n, light(n))).*/




  /* INITIAL STATE */
initially(robot-position, pos-0-0).
initially(candy-position(c0), pos-0-0). initially(candy-position(c1), pos-0-1). initially(candy-position(c2), pos-0-2). initially(candy-position(c3), pos-0-3).
initially(candy-position(c4), pos-1-0). initially(candy-position(c5), pos-1-1). initially(candy-position(c6), pos-1-2). initially(candy-position(c7), pos-1-3).
initially(candy-position(c8), pos-2-0). initially(candy-position(c9), pos-2-1). initially(candy-position(c10), pos-2-2). initially(candy-position(c11), pos-2-3).
initially(candy-position(c12), pos-3-0). initially(candy-position(c13), pos-3-1). initially(candy-position(c14), pos-3-2). initially(candy-position(c15), pos-3-3).

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  Definitions of complex actions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%
% definizione logica dei vicini
neighbor(P1, P2) :- h-neighbor(P1, P2).
neighbor(P1, P2) :- v-neighbor(P1, P2).

% mossa verso un vicino qualsiasi
proc(move_to_some_neighbor,
  some(NP, [
    ?(robot-position = From),
    ?(neighbor(From, NP)),
    move(From, NP)
  ])
).

% vai a una posizione P
proc(go_to_position(P),
  while(neg(robot-position = P),
    move_to_some_neighbor
  )
).




%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  legality task
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

proc(control(test_projection),
  [go_to_position(pos-2-2)]
).

/* REACTIVE CONTROLLER:

This is an extension of the elevator that appears in the IJCAI-97 AND
AIJ-03 papers on ConGolog

It uses exogenous actions for temperature, smoke, and call buttons. It
also uses prioritized interrupts to handle the exogenous events and the
call buttons.

The serving of floors is still naive: just serve some pending floor

It is extended to:

  - track the state of the door
  - wait at ground floor for more requests

*/



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  INFORMATION FOR THE EXECUTOR
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Translations of domain actions to real actions (one-to-one)
actionNum(X, X).


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% EOF
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
