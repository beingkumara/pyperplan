(define (problem logistics-change-4)
(:domain logistics)
(:objects
  sem1 - semi
  dep1 dep2 - depot
  cit1 cit2 - city)
(:init (at sem1 dep1) (in-city dep1 cit1) (in-city dep2 cit2) (highway dep1 dep2 sem1))
(:goal (at sem1 dep2))
)
