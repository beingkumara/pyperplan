;; logistics domain Typed version.
;;

(define (domain logistics)
  (:requirements :strips :typing) 
  (:types truck
          semi
          airplane - vehicle
          package
          vehicle - physobj
          airport
          depot
          location - place
          city
          place 
          physobj - object)
  
  (:predicates 	(in-city ?loc - place ?city - city)
		(at ?obj - physobj ?loc - place)
    (highway ?dep1 - depot ?dep2 - depot ?veh - semi)
    (air-highway ?airp1 - airport ?airp2 - airport ?veh - airplane)
		(in ?pkg - package ?veh - vehicle))
  
(:action LOAD-TRUCK
   :parameters    (?pkg - package ?truck - truck ?loc - place)
   :precondition  (and (at ?truck ?loc) (at ?pkg ?loc))
   :effect        (and (not (at ?pkg ?loc)) (in ?pkg ?truck)))

(:action LOAD-AIRPLANE
  :parameters   (?pkg - package ?airplane - airplane ?loc - airport)
  :precondition (and (at ?pkg ?loc) (at ?airplane ?loc))
  :effect       (and (not (at ?pkg ?loc)) (in ?pkg ?airplane)))

(:action UNLOAD-TRUCK
  :parameters   (?pkg - package ?truck - truck ?loc - place)
  :precondition (and (at ?truck ?loc) (in ?pkg ?truck))
  :effect       (and (not (in ?pkg ?truck)) (at ?pkg ?loc)))

(:action UNLOAD-AIRPLANE
  :parameters    (?pkg - package ?airplane - airplane ?loc - airport)
  :precondition  (and (in ?pkg ?airplane) (at ?airplane ?loc))
  :effect        (and (not (in ?pkg ?airplane)) (at ?pkg ?loc)))

(:action DRIVE-TRUCK
  :parameters (?truck - truck ?loc-from - place ?loc-to - place ?city - city)
  :precondition
   (and (at ?truck ?loc-from) (in-city ?loc-from ?city) (in-city ?loc-to ?city))
  :effect
   (and (not (at ?truck ?loc-from)) (at ?truck ?loc-to)))

(:action FLY-AIRPLANE
  :parameters (?airplane - airplane ?loc-from - airport ?loc-to - airport)
  :precondition
   (at ?airplane ?loc-from)
  :effect
   (and (not (at ?airplane ?loc-from)) (at ?airplane ?loc-to)))

(:action MOVE-SEMI
  :parameters (?semi - semi ?dep1 - depot ?dep2 - depot)
  :precondition
   (and (at ?semi ?dep1) (highway ?dep1 ?dep2 ?semi))
  :effect
   (and (not (at ?semi ?dep1)) (at ?semi ?dep2)))

(:action LOAD-SEMI
  :parameters(?pkg - package ?semi - semi ?dep - depot)
  :precondition
  (and (at ?pkg ?dep) (at ?semi ?dep))
  :effect
  (and (not (at ?pkg ?dep)) (in ?pkg ?semi)))

(:action UNLOAD-SEMI
  :parameters(?pkg - package ?semi - semi ?dep - depot)
  :precondition
  (and (in ?pkg ?semi) (at ?semi ?dep))
  :effect
  (and (not (in ?pkg ?semi)) (at ?pkg ?dep)))
)