(define (problem logistics-change-5)
(:domain logistics)
(:objects
  sem1 - semi
  dep1 dep2 - depot
  cit1 cit2 - city
  obj1 - package)
(:init (at sem1 dep1) (at obj1 dep1) (in-city dep1 cit1) (in-city dep2 cit2) (highway dep1 dep2 sem1))
(:goal (at obj1 dep2))
)
