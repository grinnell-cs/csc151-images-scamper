;; CSC-151-NN (SEMESTER)
;; Trees (tree-recursion.scm)
;; Authors: YOUR NAMES HERE
;; Date: THE DATE HERE
;; Acknowledgements:
;;   ACKNOWLEDGEMENTS HERE

(import canvas)
(import reactive)
(import image)
(import test)
(import "trees.scm")
(import "output.scm")

;; +------------------------------+-----------------------------------
;; | Provide code: Printing trees |
;; +------------------------------+

;;; (print-binary-tree! t) -> void?
;;;   t : binary-tree?
;;; Prints tree t to the console in a well-formatted manner.
(define print-binary-tree!
  (lambda (t)
    (let (; The different levels of bullets
          [bullets (vector "* " "+ " "- " ". ")]
          ; The index of the last bullet
          [last-bullet (- (vector-length bullets) 1)]
          ; Choose the appropriate bullet for a level.
          [bullet
           (lambda (level)
             (vector-ref bullets (min level last-bullet)))]
          ; Display a binary tree at the appropriate indentation
          [helper
           (lambda (t indent)
             (if (empty-tree? t)
                 void
                 (begin
                   (print! (make-string (* indent 4) #\space))
                   (print! (bullet indent))
                   (print! (bt/t t))
                   (newline!)
                   (helper (bt/l t) (+ indent 1))
                   (helper (bt/r t) (+ indent 1)))))])
      (helper t 0))))

;;; (dump-binary-tree! t) -> void?
;;;   t : binary-tree?
;;; Prints tree t to the console in a moderately well-formatted manner.
;;; Empty trees appear as "<l>" (for an empty left subtree) or
;;; "<r>" (for an empty right subtree)
(define dump-binary-tree!
  (lambda (t)
    (let (; The different levels of bullets
          [bullets (vector "* " "+ " "- " ". ")]
          ; The index of the last bullet
          [last-bullet (- (vector-length bullets) 1)]
          ; Choose the appropriate bullet for a level.
          [bullet
           (lambda (level)
             (vector-ref bullets (min level last-bullet)))]
          ; Display a binary tree at the appropriate indentation. This
          ; includes the empty trees.
          [helper
           (lambda (t indent side)
             (begin
               (print! (make-string (* indent 4) #\space))
               (if (empty-tree? t)
                   (begin
                     (print! (string-append "<" side ">"))
                     (newline!))
                   (begin
                     (print! (bullet indent))
                     (print! (bt/t t))
                     (newline!)
                     (if (leaf? t)
                         void
                         (begin
                           (helper (bt/l t) (+ indent 1) "l")
                           (helper (bt/r t) (+ indent 1) "r")))))))])
      (helper t 0 ""))))

;; +-------------------------------------+----------------------------
;; | Provided code: Additional utilities |
;; +-------------------------------------+

;;; (binary-tree-depth tree) -> integer?
;;;   tree : binary-tree?
;;; Determine the number of levels in the tree
(define binary-tree-depth
  (lambda (tree)
    (if (empty-tree? tree)
        0
        (+ 1 (max (binary-tree-depth (bt/l tree))
                  (binary-tree-depth (bt/r tree)))))))

;;; (binary-tree-size tree) -> integer?
;;;   tree : binary-tree?
;;; Determine the number of elements in a tree
(define binary-tree-size
  (lambda (tree)
    (if (empty-tree? tree)
        0
        (+ 1
           (binary-tree-size (bt/l tree))
           (binary-tree-size (bt/r tree))))))

;;; (vector->tree vec) -> binary-tree?
;;;    vec : vector
;;; Converts a vector into a relatively balanced binary tree.
(define vector->tree
  ; The kernel builds a tree from the elements at positions lb (inclusive)
  ; to ub (exclusive).  That is, lb represents the lower bound of the
  ; range we're looking at and ub represents the upper bound.
  (let ([helper (lambda (vec lb ub)
                  (if (<= ub lb)
                      (empty-tree)
                      (let ([mid (quotient (+ lb ub) 2)])
                        (binary-tree (vector-ref vec mid)
                                     (helper vec lb mid)
                                     (helper vec (+ 1 mid) ub)))))])
    (lambda (vec)
      (helper vec 0 (vector-length vec)))))

;;; (random-vector-element vec) -> any
;;;   vec : vector?
;;; Randomly select an element from a non-empty vector
(define random-vector-element
  (lambda (vec)
    (vector-ref vec (random (vector-length vec)))))

;;; (random-list n random-thunk) -> list?
;;;   n : nonnegative-integer?
;;;   random-thunk : function?
;;; Create a random list of length n by applying random-thunk 
;;; repeatedly.
(define random-list
  (lambda (n random-thunk)
    (let ([helper
           (lambda (n so-far)
             (if (zero? n)
                 so-far
                 (helper (- n 1) (cons (random-thunk) so-far))))])
      (helper n null))))

;;; (random-tree n random-thunk) -> binary-tree?
;;;   n : nonnegative-integer?
;;;   random-thunk : function?
;;; Create a random tree of size n.
(define random-tree
  (lambda (n random-thunk)
    (if (zero? n)
        (empty-tree)
        (let ([left-size (random n)])
          (binary-tree (random-thunk)
                       (random-tree left-size random-thunk)
                       (random-tree (- n left-size 1) random-thunk))))))

;;; (random-id) -> string
;;; Create a "random" user id
(define random-id
  (let ([consonants (list->vector (string->list "BCDFGHJKLMNPQRSTVWXYZ"))]
        [vowels (list->vector (string->list "AEIOU"))]
        [c (lambda () (random-vector-element consonants))]
        [v (lambda () (random-vector-element vowels))])
    (lambda ()
      (string (c) (v) (c) (v) (c) (v)))))

;;; (random-digit) -> integer?
;;; Create a random one-digit integer (0 through 9)
(define random-digit
  (lambda ()
    (random 10)))

;;; (random-bst n) -> binary-search-tree?
;;;   n : nonnegative-integer?
;;; Construct an unpredictable bst of size n
(define random-bst
  (o vector->tree 
     list->vector 
     (r-s sort string-ci<=?)
     (r-s random-list random-id)))

;;; (binary-tree-contains? tree val) -> boolean?
;;;   tree : binary-tree?
;;;   val : any
;;; Determine if val appears somewhere in tree.
(define binary-tree-contains?
  (lambda (tree val)
    (and (not (empty-tree? tree))
         (let ([root (bt/t tree)])
           (begin
             ; (print! root)
             ; (newline!)
             (or (equal? root val)
                 (binary-tree-contains? (bt/l tree) val)
                 (binary-tree-contains? (bt/r tree) val)))))))

;;; (bst-find bst str) -> string
;;;   bst : binary-search-tree?
;;;   str : string
;;; Find str (case insensitive) in bst.  If str is not in bst, returns #f.
(define bst-find
  (lambda (bst str)
    (if (empty-tree? bst)
        #f
        (let ([root (bt/t bst)])
          (begin
            ; (print! root)
            ; (newline)
            (cond
              [(string-ci=? str root)
               root]
              [(string-ci<? str root)
               (bst-find (bt/l bst) str)]
              [else
               (bst-find (bt/r bst) str)]))))))

;; +-----------------------------+------------------------------------
;; | Provided code: Sample trees |
;; +-----------------------------+

;;; management-tree : binary-tree?
;;; A variation of the management tree from the reading.
(define management-tree
  (binary-tree "Board"
               (empty-tree)
               (binary-tree "CEO"
                            (binary-tree "Head of Engineering"
                                         (leaf "Software Developer")
                                         (leaf "Tester"))
                            (binary-tree "Head of Legal"
                                         (leaf "Lawyer")
                                         (empty-tree)))))

;;; digits-tree : binary-tree?
;;; The following tree, taken from an earlier lab
;;;        5
;;;       / \
;;;      2   7
;;;     / \   \
;;;    1   4   9
;;;           /
;;;          8
(define digits-tree
  (binary-tree 5
               (binary-tree 2
                            (leaf 1)
                            (leaf 4))
               (binary-tree 7
                            (empty-tree)
                            (binary-tree  9
                                          (leaf 8)
                                          (empty-tree)))))

;; +-------------+----------------------------------------------------
;; | Preparation |
;; +-------------+

;; a. Have the standard start-of-lab conversation

;; b. Upload this file to Scamper.

;; c. Make sure you download `output.scm` and `trees.scm` and then
;; upload them to Scamper. You should do this even if you've already
;; downloaded and uploaded the files, since we may have made changes.

;; d. Fill out the info at the top of the file.

;; e. We have a new procedure for output called `dump-binary-tree!`.
;; Compare it to `print-binary-tree!` by reading the code, then try
;; the following.

;;    > (screen-text! "black") ; or "white" for dark mode
;;    > (screen 20 40)
;;    > (print-binary-tree! management-tree)
;;    > (dump-binary-tree! management-tree)

;; +-------------------------------------------------+----------------
;; | Exercise 1: Finding the largest value in a tree |
;; +-------------------------------------------------+

;; Driver: A

;;  You may recall that in the reading, we wrote most, but not all, of a 
;; procedure that finds the largest value in a tree of real numbers.

;;; (binary-tree-largest tree) -> real?
;;;   tree : (all-of (binary-tree-of real?) (non empty?))
;;; Finds the largest value in the tree.
(define binary-tree-largest
  (lambda (tree)
    (if (leaf? tree)
        (bt/t tree)
        (max (bt/t tree)
             (binary-tree-largest (bt/l tree))
             (binary-tree-largest (bt/r tree))))))

;; As we observed in the reading, we encounter a problem when
;; one, but not both, of a node's children are empty trees.

;; Rewrite `binary-tree-largest` to address that issue. Make
;; sure to uncomment the version below and comment-out the bad
;; one above.

; (define binary-tree-largest
;   (lambda (tree)
;     (cond
;       [(leaf? tree)
;        (bt/t tree)]
;       [else
;        (max (bt/t tree)
;             (binary-tree-largest (bt/l tree))
;             (binary-tree-largest (bt/r tree)))])))

; (test-case "btlargest: leaf"
;            = 0
;            #(binary-tree-largest (leaf 0)))
; (test-case "btlargest: largest at root"
;            = 5
;            #(binary-tree-largest (binary-tree 5 (leaf 3) (leaf 4))))
; (test-case "btlargest: largest in left subtree"
;            = 6
;            #(binary-tree-largest (binary-tree 5 (leaf 6) (leaf 4))))
; (test-case "btlargest: largest in right subtree"
;            = 7
;            #(binary-tree-largest (binary-tree 5 (leaf 6) (leaf 7))))
; (test-case "btlargest: deeper tree/1"
;            = 9
;            #(binary-tree-largest 
;               (binary-tree 5
;                            (binary-tree 6
;                                         (leaf 7)
;                                         (binary-tree 5
;                                                      (leaf 8)
;                                                      (leaf 9)))
;                            (leaf 3))))
; (test-case "btlargest: deeper tree/2"
;            = 10
;            #(binary-tree-largest 
;               (binary-tree 5
;                            (binary-tree 6
;                                         (leaf 10)
;                                         (binary-tree 5
;                                                      (leaf 8)
;                                                      (leaf 9)))
;                            (leaf 3))))
; (test-case "btlargest: left subtree empty, right subtree larger"
;            = 6
;            #(binary-tree-largest 
;               (binary-tree 5
;                            (empty-tree)
;                            (leaf 6))))
; (test-case "btlargest: left subtree empty, root larger"
;            = 7
;            #(binary-tree-largest 
;               (binary-tree 7
;                            (empty-tree)
;                            (leaf 6))))
; (test-case "btlargest: right-right subsubtree empty, largest value on right"
;            = 9
;            #(binary-tree-largest 
;               (binary-tree 7
;                            (leaf 4)
;                            (binary-tree 9
;                                         (leaf 4)
;                                         (empty-tree)))))
; (test-case "btlargest: right-right subtree empty, largest value on left"
;            = 10
;            #(binary-tree-largest 
;               (binary-tree 7
;                            (leaf 4)
;                            (binary-tree 9
;                                         (leaf 10)
;                                         (empty-tree)))))
; (test-case "btlargest: right subtree empty, largest value at root"
;            = 2
;            #(binary-tree-largest 
;               (binary-tree 2
;                            (leaf -1)
;                            (empty-tree))))
; (test-case "tree contains only negative numbers"
;            = -2
;            #(binary-tree-largest 
;               (binary-tree -3
;                            (leaf -5)
;                            (leaf -2))))
; (test-case "tree contains only negative numbers, empty subtree"
;            = -3
;            #(binary-tree-largest 
;               (binary-tree -3
;                            (leaf -5)
;                            (empty-tree))))

;; +-------------------------------------+----------------------------
;; | Exercise 2: New ways to build trees |
;; +-------------------------------------+

;; Driver: B

;; a.  The code for this lab contains a procedure, `vector->tree`.
;; Read the documentation for the procedure and suggest why you think
;; we've included it in the sample code for this lab.

;; Your answer: 

;; b. Predict what results you will get for each of the following 
;; expressions. Replace the question marks with an English-language
;; descritpion of what you'd expect.

;;    > (vector->tree (vector))
;;    ?
;;    > (vector->tree (vector "a"))
;;    ?
;;    > (vector->tree (vector "a" "b"))
;;    ?
;;    > (vector->tree (vector "a" "b" "c"))
;;    ?
;;    > (vector->tree (vector "a" "b" "c" "d" "e"))
;;    ?
;;    > (vector->tree (vector "a" "b" "c" "d" "e" "f" "g"))
;;    ?

;; c. Check your results experimentally. Was there anything you discovered
;; that you did not expect?

;; Your answer:

;; d. The code for this lab contains a procedure, `random-tree`.  Read
;; the documentation for the procedure and suggest why you think we've
;; included it in the sample code for this lab.

;; Your answer:

;; e. What kind of output do you expect for each of the following?
;; Enter a note about the expected shape and contents of each tree.

;;     > (random-tree 5 random-digit)
;;     ?
;;     > (random-tree 5 random-id)
;;     ?

;; f. Try each of the commands a few times to see what you discover.

;; Your answer:

;; g. Here are two of the "shapes" given by `(random-tree 5 random-digit)`
;; (the *'s stand for "some value).

;; i.        *
;;          / \
;;         *   *
;;        / \
;;       *   *

;; ii.       *
;;          / \
;;         *   *
;;            /
;;           *
;;            \
;;             *

;; Approximately how many different "shapes" do you expect to get from 
;; `(random-tree 5 random-digit)`?  Give a short rationale for your answer.
;; PLEASE DO NOT SPEND MORE THAN TWO MINUTES ON THIS PROBLEM!

;; Your answer: 

;; h. The code for this lab contains a procedure, `random-bst`.  Read
;; the documentation for the procedure and suggest why you think we've
;; included it in the sample code for this lab.

;; Your answer: 

;; g. What shape trees do you expect to get for `(random-bst 7)`?  
;; DO NOT SPEND MORE THAN TWO MINUTES ON THIS PROBLEM!

;; Your answer:

;; h. Conduct a few experiments to check your previous answer.
;; Aftewards, record your observations.

;;     > (random-bst 7)
;;     ?
;;     > (random-bst 7)
;;     ?
;;     > (random-bst 7)
;;     ?

;; Observations: 

;; +-------------------------------+----------------------------------
;; | Exercise 3: Searching vectors |
;; +-------------------------------+

;; Driver: A

;; The reading contains two procedures for searching trees.  Before we
;; start searching trees, let's remind ourselves of how we might search
;; vectors.

;; Consider the following procedure.

;;; (vector-find vec str) -> (any-of string? boolean?)
;;;   vec : (vector-of string?)
;;;   str : string?
;;; Finds a word equal to string in vec, ignoring case..
;;; Returns false if it can't find it.
(define vector-find
  (lambda (vec str)
    (let ([helper 
           (lambda (pos)
             (if (>= pos (vector-length vec))
                 #f
                 (let ([current (vector-ref vec pos)])
                   (begin
                     ; (print! current)
                     ; (newline!)
                     (if (string-ci=? str current)
                         current
                         (helper (- pos 1)))))))])
      (helper 0))))

;; a. Explain, in your own words, how this procedure works.

;; Your explanation.

;; b. Consider the following vector.

(define names (vector "Aardvark" "Chinchilla" "Dingo" "Emu" "Fennec Fox"
                      "Gnu" "Hippo" "Iguana" "Jackalope" "Llama" "Skink"))

;; What names do you expect the `vector-find` to look at when searching
;; for `"Koala"`?

;; Your answer: 

;; c. Check your answer experimentally. You might find it easiest to
;; do so by uncommenting the calls to `print!` and `newline!` and then
;; using the following lines. 

;;     > (screen 40 20)
;;     > (screen-text! "black") ; (or "white" for dark mode)
;;     > (vector-find names "Koala")

;; Alternately, you could trace a call to `(vector-find names "Koala")`.

;; Your observations: 

;; d. If the vector contains 1000 elements, how many values do you
;; expect to look at when searching for an element that DOES NOT APPEAR
;; in the vector.

;; Your answer: 

; +-----------------------------+------------------------------------
; | Exercise 4: Searching trees |
; +-----------------------------+

;; Driver: B

;; a. The reading and lab provide two different procedures for searching
;; trees, `binary-tree-contains?` and `bst-find`.  How are they similar?
;; How do they differ?

;; Similarities:

;; Differences:

;; b. The following code converts the vector from the prior exercise
;; to a tree.  Sketch the tree here using whatever technique you'd
;; like (e.g., ASCII art, indented racket code, etc.).

; A tree of names
(define ton (vector->tree names))

;; "Sketch":
;;

;; c. What names do you expect `(binary-tree-contains? ton "Koala")` to look at?
;; 
;; Your answer: 

;; d. Check your answer experimentally using a similar process to step c 
;; in the previous exercise. Summarize what you discovered.

;; e. What names do you expect the `(binary-tree-contains? ton "Llama")` to 
;; look at?

;; Your answer:

;; f. Check your answer experimentally.

;; Your observations:

;; f. If the vector from which we built the tree contained 1000 elements,
;; how many values do you expect `binary-tree-contains?` to look at
;; when searching for an element that DOES NOT APPEAR in the tree.

;; Your answer:

;; +-------------------------------------------+----------------------
;; | Exercise 5: Searching binary search trees |
;; +-------------------------------------------+

;; Driver: A

;; a. What names do you expect the `bst-find` to look at in a call to
;; `(bst-find? ton "Llama")`?

;; Your answer:

;; b. Check your answer experimentally.

;; Summary of your experiment: 

;; c. What names do you expect `bst-find` to look at when searching
;; for `"Koala"`?

;; Your answer:

;; d. Check your answer experimentally.

;; Summary of your experiment: 

;; e. If the vector contains 1000 elements, how many values do you
;; expect to look at when searching for an element not in the vector?

;; Your answer:

;; Check your answer experimentally with `(bst-find (random-bst 1000) "Koala")`.

;; +----------------------------------+-------------------------------
;; | Exercise 6: Searching, revisited |
;; +----------------------------------+

;; Driver: B

;; Let's search another vector, this time of science disciplines.

(define sciences
  (vector->tree (vector "Mathematics" "Statistics" "Computer Science"
                        "Physics" "Chemistry" "Biological Chemistry"
                        "Biology" "Psychology")))

;; a. What values do you expect `bst-find` to consider as it looks 
;; for `"Psychology"` in this tree?

;; Your answer: 

;; b. Check your answer experimentally using tracing or printing.

;; Summary of what you discovered: 

;; c. What values do you expect `bst-find` to consider as it looks for
;; `"Computer Science"`?

;; Your answer:

;; d.  Check your answer experimentally.

;; Summary of what your discovered.

;; e. If your experimental results did not match your predicted results, 
;; explain why.

;; Answer: 

;; +------------------+-----------------------------------------------
;; | Submit your work |
;; +------------------+

;; Yes, it's that time again. Please submit your work on Gradescope.

;; +---------------------------+--------------------------------------
;; | For those with extra time |
;; +---------------------------+

;; If you find that you have extra time, you should attempt one or more
;; of the following exercises.

;; +----------------------------+-------------------------------------
;; | Extra 1: Tallying in trees |
;; +----------------------------+

;; Write a procedure, `(binary-tree-tally-odd tree)`, that takes a tree
;; of integers as parameters and returns a count of odd integers in
;; the tree.

(define binary-tree-tally-odd
  (lambda (tree)
    0))

;    (if (empty-tree? tree)
;        *BASE-CASE*
;        (*COMBINE* (*PROCESS* (bt/t tree))
;                   (binary-tree-tally-odd (bt/l tree))
;                   (binary-tree-tally-odd (bt/r tree))))))

; (test-case "btto: empty tree"
;            = 0
;            #(binary-tree-tally-odd (empty-tree)))
; (test-case "btto: even leaf"
;            = 0
;            #(binary-tree-tally-odd (leaf 2)))
; (test-case "btto: odd leaf"
;            = 1
;            #(binary-tree-tally-odd (leaf 3)))
; (test-case "btto: non-trivial tree/1"
;            = 0
;            #(binary-tree-tally-odd 
;               (binary-tree 4 
;                            (binary-tree 2 (leaf 0) (leaf 8))
;                            (binary-tree 6 (leaf 10) (leaf 8)))))
; (test-case "btto: non-trivial tree/2"
;            = 1
;            #(binary-tree-tally-odd 
;               (binary-tree 4 
;                            (binary-tree 2 (leaf 0) (leaf 8))
;                            (binary-tree 6 (leaf 10) (leaf 7)))))
; (test-case "btto: non-trivial tree/3"
;            = 2
;            #(binary-tree-tally-odd 
;               (binary-tree 5
;                            (binary-tree 2 (leaf 0) (leaf 8))
;                            (binary-tree 6 (leaf 10) (leaf 7)))))
; (test-case "btto: non-trivial tree/3"
;            = 3
;            #(binary-tree-tally-odd 
;               (binary-tree 5
;                            (binary-tree 1 (leaf 0) (leaf 8))
;                            (binary-tree 6 (leaf 10) (leaf 7)))))
; (test-case "btto: non-trivial tree/4"
;            = 4
;            #(binary-tree-tally-odd 
;               (binary-tree 5
;                            (binary-tree 1 (leaf 3) (leaf 8))
;                            (binary-tree 6 (leaf 10) (leaf 7)))))

;; +---------------------------+--------------------------------------
;; | Extra 2: Flattening trees |
;; +---------------------------+

;; a. Write a function `(flatten-tree t)` which takes a tree `t` as
;; input and outputs a list containing all of the elements of `t`.

;; Note: `(append l1 l2)` takes two lists `l1` and `l2` and returns 
;; a list that is the result of appending `l2` onto the end of `l1`.
;; `append` can also take more than two lists as inputs. 
;; You will likely want to use `append` in joining the results of the
;; recursive calls.

;;; (flatten-tree t) -> list?
;;;   t : binary-tree?
;;; Convert t to a list.  Each element in t appears once in the list.
(define flatten-tree
  (lambda (t)
    null))

;   (if (empty-tree? t)
;       *BASE-CASE*
;       (*COMBINE* (*PROCESS* (bt/t t))
;                  (flatten-tree (bt/l t))
;                  (flatten-tree (bt/r t))))))

;; b. What do you expect to get from `(flatten-tree digits-tree)`

;; Your answer: 

;; c. Check your answer experimentally. Replace the question mark with
;; the result.

;;     > (flatten-tree digits-tree)
;;     ?

;; d. Note that in the recursive case of `flatten-tree`, there are three
;; "lists" that you are combining:

;; * The current element (as a list of one element).
;; *  A list containing the values from the left subtree.
;; *  A list containing the values from the right subtree.

;; In the reading, we talked about changing the order of recursive
;; calls to the left- and right-subtrees for `tree-sum`. Does the order
;; matter here?

;; Your answer: 

;; e.  Write *two additional variants* of `flatten-tree` that produce
;; *different* ordering of the elements with the restriction that the
;; elements in the left subtree have to appear before the elements in
;; the right subtree.  (Basically, you'll just need to switch where
;; you handle the root/top relative to the subtrees.)

;; IMPORTANT: When implementing these functions, make sure your recursive
;;            calls are made to those functions. In other words, don't
;;            recursively call `flatten-tree` from flatten-tree-alt-1!

(define flatten-tree-alt-1
  (lambda (t)
    null))

(define flatten-tree-alt-2
  (lambda (t)
    null))

;; f. When you are done, you should have three implementations of
;; `flatten-tree` that produce different orderings of the input list. The
;; canonical name for these traversals are *pre-order*, *in-order*, and
;; *post-order* traversals. Use your intuition about the prefixes "pre"
;; (before), "in" (between), and "post" (after) to describe which order
;; each does.

;; flatten-tree is ???-order.

;; flatten-tree-alt-1 is ???-order.

;; flatten-tree-alt-2 is ???-order.
