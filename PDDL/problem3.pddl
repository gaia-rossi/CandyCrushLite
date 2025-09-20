(define (problem candyCrushLiteEasyProblem) 
    (:domain candyCrushLiteDomain)
(:objects
    ;positions
            pos-0-1 pos-0-2 pos-0-3 
    pos-1-0 pos-1-1 pos-1-2 pos-1-3 pos-1-4
    pos-2-0 pos-2-1 pos-2-2 pos-2-3 pos-2-4
    pos-3-0 pos-3-1 pos-3-2 pos-3-3 pos-3-4
            pos-4-1 pos-4-2 pos-4-3         - position
    ;candies
    c0 c1 c2 
    c3 c4 c5 c6 c7 
    c8 c9 c10 c11 c12 
    c13 c14 c15 c16 c17
    c18 c19 c20 - candy
    ;flavors: to change?
    orange strawberry blueberry watermelon lemon - flavor
)

(:init
    (= (total-cost) 0)
    (robot-at pos-2-2)    
    (candy-at c0 pos-0-1) (candy-at c1 pos-0-2) (candy-at c2 pos-0-3) 
    (candy-at c3 pos-1-0) (candy-at c4 pos-1-1) (candy-at c5 pos-1-2) (candy-at c6 pos-1-3) (candy-at c7 pos-1-4)
    (candy-at c8 pos-2-0) (candy-at c9 pos-2-1) (candy-at c10 pos-2-2) (candy-at c11 pos-2-3) (candy-at c12 pos-2-4) 
    (candy-at c13 pos-3-0) (candy-at c14 pos-3-1) (candy-at c15 pos-3-2) (candy-at c16 pos-3-3) (candy-at c17 pos-3-4)
    (candy-at c18 pos-4-1) (candy-at c19 pos-4-2) (candy-at c20 pos-4-3) 
    (HAS-FLAVOR c0 lemon) (HAS-FLAVOR c1 watermelon) (HAS-FLAVOR c2 lemon)
    (HAS-FLAVOR c3 orange) (HAS-FLAVOR c4 watermelon) (HAS-FLAVOR c5 lemon) (HAS-FLAVOR c6 blueberry) (HAS-FLAVOR c7 watermelon) 
    (HAS-FLAVOR c8 lemon) (HAS-FLAVOR c9 orange) (HAS-FLAVOR c10 blueberry) (HAS-FLAVOR c11 strawberry) (HAS-FLAVOR c12 blueberry) 
    (HAS-FLAVOR c13 orange) (HAS-FLAVOR c14 blueberry) (HAS-FLAVOR c15 strawberry) (HAS-FLAVOR c16 lemon) (HAS-FLAVOR c17 blueberry)
    (HAS-FLAVOR c18 blueberry) (HAS-FLAVOR c19 strawberry) (HAS-FLAVOR c20 lemon)
    ;horizontal neighbours  
    (H-NEIGHBOR pos-0-1 pos-0-2) (H-NEIGHBOR pos-0-2 pos-0-3) 
    (H-NEIGHBOR pos-1-0 pos-1-1) (H-NEIGHBOR pos-1-1 pos-1-2) (H-NEIGHBOR pos-1-2 pos-1-3) (H-NEIGHBOR pos-1-3 pos-1-4)
    (H-NEIGHBOR pos-2-0 pos-2-1) (H-NEIGHBOR pos-2-1 pos-2-2) (H-NEIGHBOR pos-2-2 pos-2-3) (H-NEIGHBOR pos-2-3 pos-2-4)
    (H-NEIGHBOR pos-3-0 pos-3-1) (H-NEIGHBOR pos-3-1 pos-3-2) (H-NEIGHBOR pos-3-2 pos-3-3) (H-NEIGHBOR pos-3-3 pos-3-4)
    (H-NEIGHBOR pos-4-2 pos-4-3)
    ;horizontal, symmetric
    (H-NEIGHBOR pos-0-2 pos-0-1) (H-NEIGHBOR pos-0-3 pos-0-2) 
    (H-NEIGHBOR pos-1-1 pos-1-0) (H-NEIGHBOR pos-1-2 pos-1-1) (H-NEIGHBOR pos-1-3 pos-1-2) (H-NEIGHBOR pos-1-4 pos-1-3)
    (H-NEIGHBOR pos-2-1 pos-2-0) (H-NEIGHBOR pos-2-2 pos-2-1) (H-NEIGHBOR pos-2-3 pos-2-2) (H-NEIGHBOR pos-2-4 pos-2-3)
    (H-NEIGHBOR pos-3-1 pos-3-0) (H-NEIGHBOR pos-3-2 pos-3-1) (H-NEIGHBOR pos-3-3 pos-3-2) (H-NEIGHBOR pos-3-4 pos-3-3)
    (H-NEIGHBOR pos-4-3 pos-4-2)
    ;vertical neighbours
    (V-NEIGHBOR pos-1-0 pos-2-0) (V-NEIGHBOR pos-2-0 pos-3-0)
    (V-NEIGHBOR pos-0-1 pos-1-1) (V-NEIGHBOR pos-1-1 pos-2-1) (V-NEIGHBOR pos-2-1 pos-3-1) (V-NEIGHBOR pos-3-1 pos-4-1)
    (V-NEIGHBOR pos-0-2 pos-1-2) (V-NEIGHBOR pos-1-2 pos-2-2) (V-NEIGHBOR pos-2-2 pos-3-2) (V-NEIGHBOR pos-3-2 pos-4-2)
    (V-NEIGHBOR pos-0-3 pos-1-3) (V-NEIGHBOR pos-1-3 pos-2-3) (V-NEIGHBOR pos-2-3 pos-3-3) (V-NEIGHBOR pos-3-3 pos-4-3)
    (V-NEIGHBOR pos-1-4 pos-2-4) (V-NEIGHBOR pos-2-4 pos-3-4)
    ;vertical, symmetric
    (V-NEIGHBOR pos-2-0 pos-1-0) (V-NEIGHBOR pos-3-0 pos-2-0)
    (V-NEIGHBOR pos-1-1 pos-0-1) (V-NEIGHBOR pos-2-1 pos-1-1) (V-NEIGHBOR pos-3-1 pos-2-1) (V-NEIGHBOR pos-4-1 pos-3-1)
    (V-NEIGHBOR pos-1-2 pos-0-2) (V-NEIGHBOR pos-2-2 pos-1-2) (V-NEIGHBOR pos-3-2 pos-2-2) (V-NEIGHBOR pos-4-2 pos-3-2)
    (V-NEIGHBOR pos-1-3 pos-0-3) (V-NEIGHBOR pos-2-3 pos-1-3) (V-NEIGHBOR pos-3-3 pos-2-3) (V-NEIGHBOR pos-4-3 pos-3-3)
    (V-NEIGHBOR pos-2-4 pos-1-4) (V-NEIGHBOR pos-3-4 pos-2-4)
)

(:goal (forall (?p - position ?c - candy)
                (not (candy-at ?c ?p))
            )
        )

(:metric minimize (total-cost)) ; maximize matches implicitly
)
