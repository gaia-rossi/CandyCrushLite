(define (domain candyCrushLiteDomain)
    (:requirements :strips :typing :action-costs)

    (:types
        position candy flavor - object
    )

    (:predicates
        ;dynamic predicates
        (robot-at ?p - position)
        (candy-at ?c - candy ?p - position )
        (matched ?c1 ?c2 ?c3 - candy)
        
        ;static predicates
        (H-NEIGHBOR ?p1 ?p2 - position) ;true iff p1 and p2 are nearby positions horizontally
        (V-NEIGHBOR ?p1 ?p2 - position);true iff p1 and p2 are nearby positions vertically
        (HAS-FLAVOR ?c - candy ?f - flavor)
    )

    (:functions
        (total-cost)
    )
;actions
    ;action to move in the grid
    (:action move
        :parameters (?from ?to - position)
        :precondition (and (robot-at ?from) 
                        (or (V-NEIGHBOR ?from ?to) (H-NEIGHBOR ?from ?to))) 
        :effect (and (robot-at ?to) (not (robot-at ?from))
                    (increase (total-cost) 1))
    )

    ;action to swap candies : pick candy and move it and place it and move the other to the first place ?
    ;action to clean up after the swap ??

    ;swap-up, swap-down, swap-left, swap-right ?? hai solo definizione di neighbours

    (:action detect_match
        :parameters (?c1 ?c2 ?c3 - candy ?f - flavor ?p1 ?p2 ?p3 - position)
        :precondition (and (HAS-FLAVOR ?c1 ?f) (HAS-FLAVOR ?c2 ?f) (HAS-FLAVOR ?c3 ?f)
                            (candy-at ?c1 ?p1) (candy-at ?c2 ?p2) (candy-at ?c3 ?p3)
                            (or (and (H-NEIGHBOR ?p1 ?p2) (H-NEIGHBOR ?p2 ?p3))
                                (and (V-NEIGHBOR ?p1 ?p2) (V-NEIGHBOR ?p2 ?p3)))
                            (not (= ?c1 ?c2)) (not (= ?c1 ?c3)) (not (= ?c2 ?c3)))
        :effect (and (matched ?c1 ?c2 ?c3)
                    (not (candy-at ?c1 ?p1)) (not (candy-at ?c2 ?p2)) (not (candy-at ?c3 ?p3)))  
    )
    
    (:action swap
        :parameters (?c1 ?c2 - candy ?p1 ?p2 - position)
        :precondition (and (candy-at ?c1 ?p1) (candy-at ?c2 ?p2)
                            (or (V-NEIGHBOR ?p1 ?p2) (H-NEIGHBOR ?p1 ?p2))
                            (robot-at ?p1))
        :effect (and (not (candy-at ?c1 ?p1)) (not (candy-at ?c2 ?p2))
                        (candy-at ?c1 ?p2) (candy-at ?c2 ?p1)
                        (not (robot-at ?p1)) (robot-at ?p2)
                        (increase (total-cost) 1))
    )
      
)