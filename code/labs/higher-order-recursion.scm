;; CSC 151-NN (Fall 2026)
;; Lab: Higher-order recursion
;; Authors: YOUR NAMES HERE
;; Date: THE DATE HERE
;; Acknowledgements:
;;   ACKNOWLEDGEMENTS HERE

;; In this lab, we'll wrap up our exploration of fundamental recursion
;; techniques by exploring what we can write with higher-order
;; procedures.

;; We'll be writing a number of functions in this lab, so you are not
;; obligated to write doc comments or rackunit tests for your work.
;; However, you should still gain confidence that your code works by
;; trying it out on a few examples before moving on to the next problem.
;; (Or you could write some tests, because it shouldn't be much more effort
;; than running experiments.)

(import test)

;; +------------------------------------+-----------------------------
;; | Exercise 0: Review the self checks |
;; +------------------------------------+

;; Review the first two self checks from the reading.

;; Driver: A

;; a. Write `my-filter`.

;;; (my-filter proc? lst) -> list?
;;;   proc? : function?
;;;   lst : list?
;;; Select all of the elements of lst for which proc? holds.
;;; proc? must be legally applicable to all elements of lst.
(define my-filter
  (lambda (proc? lst)
    lst))

;; Driver: B

;; b. Implement right section.

;;; (right-section fun right) -> function?
;;;   fun : function?
;;;   right: any
;;; Fill in one parameter to fun (a two-parameter function), returning a 
;;; new function.
(define right-section
  (lambda (fun right)
    (lambda (left) left)))

;; c. Verify that right section works as expected.

(define add2 (right-section + 2))
(define sub2 (right-section - 2))

; (test-case "add2: Quick test"
;            = 7
;            #(add2 5))
; (test-case "sub2: Quick test"
;            = 3
;            #(sub2 5))

;; +-------------------------------------+----------------------------
;; | Exercise 1: Reviewing the big three |
;; +-------------------------------------+

;; Driver: A

;; You've just written `filter`.  Complete the definitions of the
;; remaining two elements of the big three: `map` and `reduce`.

;; Try to do so by figuring it out together, rather than relying on
;; your notes.

(define my-map
  (lambda (fun lst)
    lst))

; (my-reduce-right op (list v1 v2 ... vn))
;   -> (op v1 (op v2 (op .... (op vn-1 vn))))
; For example,
; (reduce-right + (list 1 2 3 4 5))
;   -> (+ 1 (+ 2 (+ 3 (+ 4 5))))
(define my-reduce-right
  (lambda (op lst)
    0))

;; +--------------------------------------------+---------------------
;; | Exercise 2: Generalizing famous procedures |
;; +--------------------------------------------+

;; Driver: B

;; In many of the recursive functions we have written, we have hard-coded
;; an equality comparison into the computation. However, we might find
;; it useful to instead generalize this equality to an arbitrary boolean
;; predicate.

;; a. `(index-of lst val)` returns the index of the first occurrence
;; of `val` in list `lst`. This function is specialized to compare for 
;; equality on `val`.

;; Write a recursive function, `(index-of-matching lst pred?)`, that takes a
;; list, `lst`, and a predicate (unary function that produces a boolean),
;; `pred?`, and returns the *index* of the first element of `lst` that
;; satisfies `pred?`. If no element of `lst` satisfies `pred?`, then
;; you can do whatever you want (crash, return any value,e tc.)

;; You may want to use a helper that keeps track of the position in the
;; list. (But please cdr through the list as you go, using that index only
;; for the result. Avoid `list-ref`!)

;; Alternately, you can use direct recursion and skip the helper procedure.
;; Hint: if X is element 10 of `(cdr lst)`, then it's element 11 of `lst`.

;;; (index-of-matching lst pred?) -> integer?
;;;   lst : list?
;;;   pred? : function?
;;; Finds the index of the first value in `lst` for which `pred?` holds. 
;;; `pred?` must be applicable to all elements of `lst`.
;;; `pred?` must hold for at least one element of `lst`.
(define index-of-matching
  (lambda (lst pred?)
    -1))

; (test-case "i-o-m: odd number at position 0"
;            = 0
;            #(index-of-matching (list 3 5 -1 4) odd?))
; (test-case "i-o-m: negative number at position 2"
;            = 2
;            #(index-of-matching (list 3 5 -1 4) negative?))
; (test-case "i-o-m: even number at position 3"
;            = 3
;            #(index-of-matching (list 3 5 -1 4) even?))
; (test-case "i-o-m: string at position 3"
;            = 3
;            #(index-of-matching (list 1 2 3 "four") string?))

;; b. Use `index-of-matching` to define `(my-index-of lst val)`, which 
;; behaves identically to the standard definition of `index-of`.  

;; You may not use explicit recursion in writing `my-index-of`.

;; Note that while `my-index-of` cannot be recursive, the procedures
;; you call in `my-index-of` can be.  For example, your body may 
;; (and probably should) include a call to `index-of-matching`.

;; Hint: what predicate can we define that has the same effect as what
;; `index-of` checks?

;;; (my-index-of lst val) -> integer?
;;;   lst : list?
;;;   val : any
;;; Finds the index of the first appearance of `val`.  Assumes
;;; that `val` appears somewhere in `lst`.
(define my-index-of
  (lambda (lst val)
    (index-of-matching lst true?))) ; replace the `true?` with an appropriate predicate

; (test-case "mio: first"
;            = 0
;            #(my-index-of (list "alpha" "bravo" "charlie" "delta" "echo") "alpha"))
; (test-case "mio: middle"
;            = 2
;            #(my-index-of (list "alpha" "bravo" "charlie" "delta" "echo") "charlie"))
; (test-case "mio: last"
;            = 4
;            #(my-index-of (list "alpha" "bravo" "charlie" "delta" "echo") "echo"))

;; c. Rewrite `index-of-matching` so that it returns -1, rather than crashing,
;; if the value isn't in the list.  If your `index-of-matching` already returns 
;; -1, you need not make changes.

;; Note that best strategy is to write a helper procedure that takes the current
;; position as a parameter.

;;; (new-index-of-matching lst pred?) -> integer? 
;;;   lst : list?
;;;   pred? : procedure? (applicable to the elements of lst)
;;; Finds the index of the first value in `lst` for which `pred?`
;;; holds.  If no such element exists, returns false (-1).
; (define index-of-matching
;  (lambda (lst pred?)
;    -1))

;; +--------------------------------+---------------------------------
;; | Exercise 3: Making multipliers |
;; +--------------------------------+

;; Driver: A

;; Write a procedure, `(make-multiplier n)`, that returns a new procedure
;; that takes one argument (say, `val`) and returns `n` times that number.
;; You may not use any of the section procedures in writing `make-multiplier`.

;;; (make-multiplier n) -> procedure?
;;;   n : number?
;;; Return a procedure that takes one parameter and returns
;;; n times that number.
(define make-multiplier
  (lambda (n)
    0))

; (define multiply-by-5 (make-multiplier 5))
; (test-case "multiply-by-5 test one"
;            = 10
;            #(multiply-by-5 2))

;; +--------------------------+---------------------------------------
;; | Exercise 4: Partitioning |
;; +--------------------------+

;; Driver: B

;; Here is a trickier recursive function to implement that ties together
;; all of the fundamentals we've discussed in the course so far:

;; `(partition pred? lst)` takes a predicate, `pred?`, and a list, `lst`,
;; and returns a list of two lists where the first element is a list of 
;; the elements of `lst` that satisfy `pred?` (that is, for which `pred?` 
;; returns true). The second element of the pair is a list of the elements 
;; of `lst` that do not satisfy `pred?` (that is, for which `pred?` returns 
;; false).

;; For example:

;;    > (partition even? (list 1 9 2 3 4 5 1 0))
;;    (list (list 2 4 0) (list 1 9 3 5 1))
;;    > (partition (r-s >= 5) (list 1 9 2 3 4 5 1 0))
;;    (list (list 9 5) (list 1 2 3 4 1 0))

;; You can assume that the predicate can be successfully applied to every
;; element of the list.

;; Note that the relative order of the elements of the lists should be
;; preserved.

;; Please do not use `filter` to write `partition`.

;;; (partition lst pred?) -> (list-of list?)
;;;   lst : list?
;;;   pred? : function?
;;; Partitions `lst` into those values for which `pred?` holds and
;;; those for which it does not hold.
;;; `pred?` must be applicable to every element of `lst`.
(define partition
  (lambda (lst pred?)
    (list null null)))

;; Hint: There are at least two patterns one might use to write `partition`.

;; We could use direct recursion.

;;  (define partition
;;    (lambda (lst pred?)
;;      (if (null? lst)
;;          (list null null)
;;          (let [(recursive-result (partition (cdr lst) pred?))]
;;            ???))))

;; We could use a helper that keeps track of the two lists that we are
;; building.

;;  (define partition
;;    (lambda (lst pred?)
;;      (partition/helper lst pred? null null)))

;;  (define partition/helper
;;    (lambda (lst pred? these those)
;;      ???))

;; +------------------+-----------------------------------------------
;; | Submit your work |
;; +------------------+

;; Yes, it's that point in the lab. Submit your work. Then go on and 
;; do some of the extra problems, at least if you have time.

;; +---------------------------+--------------------------------------
;; | For those with extra time |
;; +---------------------------+

;; If you find that you have extra time, you might try one or more of
;; the following problems.

;; +-------------------+----------------------------------------------
;; | Extra 1: Tallying |
;; +-------------------+

;; Write a procedure, `(my-tally lst pred?)`, that counts the number of
;; values in `lst` for which the predicate holds.

;; Please don't use `filter` to write `tally`.

;;; (my-tally lst pred?) -> integer?
;;;   lst : list?
;;;   pred? : function?
;;; Counts the number of elements of `lst` for which `pred?` holds.
;;; Note that `pred?` must be applicable to all elements of `lst`.
(define my-tally
  (lambda (lst pred?)
    0))

;; +-------------------------+----------------------------------------
;; | Extra 2: Left reduction |
;; +-------------------------+

;; a. Complete the definition of `reduce-left` below. Recall that
;; `reduce-left` is like `reduce-right` except that it treats its binary
;; function as left-associative rather than right-associative.

;; You may find it helpful to work an example by hand, such as
;; `(reduce-left - '(1 2 3 4))`.

; (reduce-left op '(v1 v2 ... vn))
;   -> (op ... (op (op v1 v2) v3) ... vn)
(define my-reduce-left
  (lambda (op lst)
    (reduce-left/kernel op (car lst) (cdr lst))))

(define reduce-left/kernel
  (lambda (op so-far remaining)
    (if (null? remaining)
        so-far
        (reduce-left/kernel op "something" (cdr remaining)))))

;; b. Complete the definitions of example-list and example-op below
;; so that left-result and right-result produce *different* lists. In
;; other words, choose arguments to reduce-left and reduce-right that
;; depend on the associativity of the binary operations, e.g., in
;; contrast to (+) which is commutative and thus does not depend on
;; the associativity of the fold. Try to come up with an example not
;; found in the reading.  

(define example-list null)

(define example-op +)

;; Uncomment the following lines once you have implemented both `reduce-left`
;; and `reduce-right`.

; (define left-result (reduce-left example-op example-list))
; (define right-result (reduce-right example-op example-list))

