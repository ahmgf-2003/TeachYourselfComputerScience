#lang racket
(require simply-scheme)


'(Exercise 1.6)
'(The new if will use applicative order which gonna make the sqrt fucntion run in an infinte loop)

'(Exercise 1.7)
'(old sqrt)
(define (sqrt x)
  (sqrt-iter 1.0 x))

(define (sqrt-iter guess x)
  (if (good-enough? guess x)
      guess
      (sqrt-iter (improve guess x)
                 x)))

(define (good-enough? guess x)
  (< (abs (- (square guess) x))
     0.001))

(define (improve guess x)
  (average guess (/ x guess)))

(define (average x y)
  (/ (+ x y) 2))

(define (square x)
  (* x x))

(sqrt 3) ; right answer
(sqrt 0.0004) ; wrong answer
(sqrt 1e-20) ; right answer

'(new sqrt)
(define (new-sqrt x)
  (new-sqrt-iter 1.0 x))

(define (new-sqrt-iter guess x)
  (if (new-good-enough? guess (improve guess x))
      guess
      (new-sqrt-iter (improve guess x) x)))


(define (new-good-enough? guess new-guess)
   (< (abs (- guess new-guess)) 0.00000000000000001))

(sqrt 3) ; right answer
(new-sqrt 0.000004) ; right answer
(new-sqrt 1e-20) ; right answer

'(Exercise 1.8)
(define (cube x)
  (cube-iter 1.0 x))

(define (cube-iter guess x)
  (if (new-good-enough? guess (new-improve guess x))
      guess
      (cube-iter (new-improve guess x) x)))

(define (new-improve y x)
  (/ (+ (/ x (square y)) (* 2 y))
     3))

(cube 8)
(cube 125)
(cube 0.00008)
(cube 450551515155151)