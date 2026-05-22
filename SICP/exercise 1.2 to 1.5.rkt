#lang sicp

'(exercise 1.2)
(/
 (+ 5 4
    (- 2
       (- 3
          (+ 6 (/ 4 5)))))
 (* 3 (- 6 3) (- 2 7)))

'(exercise 1.3)
(define (sum-largest-numbers a b c)
  (cond ((and (< a b) (< a c)) (+ b c))
        ((and (< b a) (< b c)) (+ a c))
        (else (+ a b))))
(sum-largest-numbers 1 2 3)

'(exercise 1.4)
'(that procdures is used to to get always positive value and it check if b greater than 0
       then it gonna make a (+ a b)
       if not then will make (- a b)
       and both will return value = or greater than 0
       )

'(exercise 1.5)
'( in applicatve order:-
      it will face a problem and i will keep  evaluating (p) forever
      in normal order:-
      it won't face a problem cuz the variable (p) will never get excuted
      )