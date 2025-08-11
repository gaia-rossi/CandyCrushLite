(define (problem candyCrushLiteEasyProblem) 
    (:domain candyCrushLiteDomain)
(:objects
    ;positions
    pos-0-0 pos-0-1 pos-0-2 pos-0-3 
    pos-1-0 pos-1-1 pos-1-2 pos-1-3
    pos-2-0 pos-2-1 pos-2-2 pos-2-3
    pos-3-0 pos-3-1 pos-3-2 pos-3-3 - position
    ;candies
    c0 c1 c2 c3 
    c4 c5 c6 c7 
    c8 c9 c10 c11
    c12 c13 c14 c15 - candy
    ;flavors
    orange strawberry blueberry watermelon lemon - flavor
)

(:init
    (= (total-cost) 0)
    (robot-at pos-0-0)
    (candy-at c0 pos-0-0) (candy-at c1 pos-0-1) (candy-at c2 pos-0-2) (candy-at c3 pos-0-3)
    (candy-at c4 pos-1-0) (candy-at c5 pos-1-1) (candy-at c6 pos-1-2) (candy-at c7 pos-1-3)
    (candy-at c8 pos-2-0) (candy-at c9 pos-2-1) (candy-at c10 pos-2-2) (candy-at c11 pos-2-3)
    (candy-at c12 pos-3-0) (candy-at c13 pos-3-1) (candy-at c14 pos-3-2) (candy-at c15 pos-3-3)
    (HAS-FLAVOR c0 watermelon) (HAS-FLAVOR c1 strawberry) (HAS-FLAVOR c2 strawberry) (HAS-FLAVOR c3 blueberry)
    (HAS-FLAVOR c4 lemon) (HAS-FLAVOR c5 orange) (HAS-FLAVOR c6 lemon) (HAS-FLAVOR c7 watermelon) 
    (HAS-FLAVOR c8 blueberry) (HAS-FLAVOR c9 blueberry) (HAS-FLAVOR c10 strawberry) (HAS-FLAVOR c11 watermelon)
    (HAS-FLAVOR c12 watermelon) (HAS-FLAVOR c13 strawberry) (HAS-FLAVOR c14 lemon) (HAS-FLAVOR c15 orange) 
    ;horizontal neighbours  
    (H-NEIGHBOR pos-0-0 pos-0-1) (H-NEIGHBOR pos-0-1 pos-0-2) (H-NEIGHBOR pos-0-2 pos-0-3)
    (H-NEIGHBOR pos-1-0 pos-1-1) (H-NEIGHBOR pos-1-1 pos-1-2) (H-NEIGHBOR pos-1-2 pos-1-3)
    (H-NEIGHBOR pos-2-0 pos-2-1) (H-NEIGHBOR pos-2-1 pos-2-2) (H-NEIGHBOR pos-2-2 pos-2-3)
    (H-NEIGHBOR pos-3-0 pos-3-1) (H-NEIGHBOR pos-3-1 pos-3-2) (H-NEIGHBOR pos-3-2 pos-3-3)
    ;horizontal, symmetric
    (H-NEIGHBOR pos-0-1 pos-0-0) (H-NEIGHBOR pos-0-2 pos-0-1) (H-NEIGHBOR pos-0-3 pos-0-2)
    (H-NEIGHBOR pos-1-1 pos-1-0) (H-NEIGHBOR pos-1-2 pos-1-1) (H-NEIGHBOR pos-1-3 pos-1-2)
    (H-NEIGHBOR pos-2-1 pos-2-0) (H-NEIGHBOR pos-2-2 pos-2-1) (H-NEIGHBOR pos-2-3 pos-2-2)
    (H-NEIGHBOR pos-3-1 pos-3-0) (H-NEIGHBOR pos-3-2 pos-3-1) (H-NEIGHBOR pos-3-3 pos-3-2)
    ;vertical neighbours
    (V-NEIGHBOR pos-0-0 pos-1-0) (V-NEIGHBOR pos-1-0 pos-2-0) (V-NEIGHBOR pos-2-0 pos-3-0)
    (V-NEIGHBOR pos-0-1 pos-1-1) (V-NEIGHBOR pos-1-1 pos-2-1) (V-NEIGHBOR pos-2-1 pos-3-1)
    (V-NEIGHBOR pos-0-2 pos-1-2) (V-NEIGHBOR pos-1-2 pos-2-2) (V-NEIGHBOR pos-2-2 pos-3-2)
    (V-NEIGHBOR pos-0-3 pos-1-3) (V-NEIGHBOR pos-1-3 pos-2-3) (V-NEIGHBOR pos-2-3 pos-3-3)
    ;vertical, symmetric
    (V-NEIGHBOR pos-1-0 pos-0-0) (V-NEIGHBOR pos-2-0 pos-1-0) (V-NEIGHBOR pos-3-0 pos-2-0)
    (V-NEIGHBOR pos-1-1 pos-0-1) (V-NEIGHBOR pos-2-1 pos-1-1) (V-NEIGHBOR pos-3-1 pos-2-1)
    (V-NEIGHBOR pos-1-2 pos-0-2) (V-NEIGHBOR pos-2-2 pos-1-2) (V-NEIGHBOR pos-3-2 pos-2-2)
    (V-NEIGHBOR pos-0-3 pos-1-3) (V-NEIGHBOR pos-2-3 pos-1-3) (V-NEIGHBOR pos-3-3 pos-2-3)
)

(:goal 
    (exists (?x1 ?y1 ?z1 ?x2 ?y2 ?z2 - candy) (and (matched ?x1 ?y1 ?z1) (not (= ?x1 ?y1)) (not (= ?x1 ?z1)) (not (= ?z1 ?y1))
                                                (matched ?x2 ?y2 ?z2) (not (= ?x2 ?y2)) (not (= ?x2 ?z2)) (not (= ?z2 ?y2))
                                                ;; it ensures that the two matches are different
                                                (not (= ?x1 ?x2)) (not (= ?x1 ?y2)) (not (= ?x1 ?z2))
                                                (not (= ?y1 ?x2)) (not (= ?y1 ?y2)) (not (= ?y1 ?z2))
                                                (not (= ?z1 ?x2)) (not (= ?z1 ?y2)) (not (= ?z1 ?z2)))
))

;un-comment the following line if metric is needed
;(:metric minimize (???))
)
