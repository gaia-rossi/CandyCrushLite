(define (domain candyCrushLiteDomain)
    (:requirements :strips :typing :action-costs)

    (:types
        
    )

    (:predicates
    )

    (:functions
        (total-cost)
    )
;actions
;braccio che si muove di cella in cella
    (:action action_name
        :parameters ()
        :precondition (and )
        :effect (and 
                    ;can be increased also based on some other function(s)
                    ((increase (total-cost) 1)))
    )
    
)