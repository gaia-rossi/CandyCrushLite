(define (problem candyCrushLiteEasyProblem) 
    (:domain candyCrushLiteDomain)
(:objects
    ;positions
    pos-0-0 pos-0-1 pos-0-2 
    pos-1-0 pos-1-1 pos-1-2 
    pos-2-0 pos-2-1 pos-2-2 - position
    ;candies
    c0 c1 c2
    c3 c4 c5
    c6 c7 c8 - candy
    ;flavors
    orange strawberry blueberry watermelon - flavor
)

(:init
    (= (total-cost) 0)
    (robot-at pos-0-0)
    (candy-at c0 pos-0-0) (candy-at c1 pos-0-1) (candy-at c2 pos-0-2)
    (candy-at c3 pos-1-0) (candy-at c4 pos-1-1) (candy-at c5 pos-1-2)
    (candy-at c6 pos-2-0) (candy-at c7 pos-2-1) (candy-at c8 pos-2-2)
    (HAS-FLAVOR c0 orange) (HAS-FLAVOR c1 blueberry) (HAS-FLAVOR c2 watermelon)
    (HAS-FLAVOR c3 blueberry) (HAS-FLAVOR c4 strawberry) (HAS-FLAVOR c5 watermelon)
    (HAS-FLAVOR c6 strawberry) (HAS-FLAVOR c7 blueberry) (HAS-FLAVOR c8 orange)
    ;horizontal neighbours 
    (H-NEIGHBOR pos-0-0 pos-0-1) (H-NEIGHBOR pos-0-1 pos-0-2)
    (H-NEIGHBOR pos-1-0 pos-1-1) (H-NEIGHBOR pos-1-1 pos-1-2)
    (H-NEIGHBOR pos-2-0 pos-2-1) (H-NEIGHBOR pos-2-1 pos-2-2)
    ;horizontal, symmetric
    (H-NEIGHBOR pos-0-1 pos-0-0) (H-NEIGHBOR pos-0-2 pos-0-1)
    (H-NEIGHBOR pos-1-1 pos-1-0) (H-NEIGHBOR pos-1-2 pos-1-1)
    (H-NEIGHBOR pos-2-1 pos-2-0) (H-NEIGHBOR pos-2-2 pos-2-1)
    ;vertical neighbours
    (V-NEIGHBOR pos-0-0 pos-1-0) (V-NEIGHBOR pos-1-0 pos-2-0)
    (V-NEIGHBOR pos-0-1 pos-1-1) (V-NEIGHBOR pos-1-1 pos-2-1)
    (V-NEIGHBOR pos-0-2 pos-1-2) (V-NEIGHBOR pos-1-2 pos-2-2)
    ;vertical, symmetric
    (V-NEIGHBOR pos-1-0 pos-0-0) (V-NEIGHBOR pos-2-0 pos-1-0)
    (V-NEIGHBOR pos-1-1 pos-0-1) (V-NEIGHBOR pos-2-1 pos-1-1)
    (V-NEIGHBOR pos-1-2 pos-0-2) (V-NEIGHBOR pos-2-2 pos-1-2)
)

(:goal 
    (exists (?x ?y ?z - candy) (and (matched ?x ?y ?z) (not (= ?x ?y)) (not (= ?x ?z)) (not (= ?z ?y)))
))

;un-comment the following line if metric is needed
;(:metric minimize (???))
)
