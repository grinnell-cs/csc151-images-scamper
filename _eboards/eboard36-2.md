---
title: "EBoard 36: Tree recursion (Section 2)"
number: 36
section: eboards
held: 2026-11-30
link: true
---
# {{ page.title }}

_Standard start-of-class procedure_

**Warning! You are being recorded** (and transcribed) (provided the technology
is working correctly).

_Approximate overview_

* Administrivia
* Q&A
* Pop Quiz
* Lab

Administrative stuff
--------------------

### Introductory Notes

* Welcome back! I hope you had a great break!
* Please fill out [evaluation forms for the mentors and tutors](https://grinnell.co1.qualtrics.com/jfe/form/SV_cYq5rm4fPdni7gG)
    * Yes, you get a token. 
    * Sarah Dahlby Albright, our peer education coordinator, uses the
      information to help select peer educators for the next semester. 
      She also uses the feedback to help our peer educators grow in their
      skills. So please take the time to fill it out.
* Our graders are working on getting grades on the redos to you.
* I'm working on getting grade reports to you.

### Quiz policies

* Once you've looked at a quiz during one class period, you may not take
  the quiz in another class period. (I thought this one was self-evident.)
* I will continue to allow you to take quizzes during any of the sections
  or their quiz times.
* I will continue to allow you to bring cheat sheets. Just don't cheat
  with them.
* Please respect my trust.

### Grade computation

Here's the algorithm I intend to apply to compute your grade, expressed
in Scheme/Scamper.

```
;;; (letter-grade las mps tokens missing) -> string?
;;;   las : positive-integer?
;;;   mps : positive-integer?
;;;   tokens : integer?
;;;   missing : integer?
;;; Compute a letter grade based on
;;; * the number of LAs successfully completed
;;; * the number of MPs successfully completed (MP3 doesn't count)
;;; * the number of tokens remaining (negative is bad)
;;; * the number of missing reading responses and lab writeups (6 free)
(define letter-grade
  (let ([cgrade 10]
        [dgrade 8]
        [letters (vector "F" "F" "F" "F" "F" "F" "F" "F"
                         "D" "D" "C" "C+" "B-" "B" "B+" "A-" "A" "A+")])
    (lambda (las mps tokens missing)
      (let ([mp-charge (* 3 (min 0 (- mps 5)))]
            [token-charge (min 0 (floor (/ tokens 2)))]
            [missing-charge (min 0 (floor (/ (- 6 missing) 2)))]
            [grade (max 0 (+ las mp-charge token-charge missing-charge))]
            [final-grade
             (cond 
               [(>= las cgrade)
                (max grade cgrade)]
               [(>= las dgrade)
                (max grade dgrade)]
               [else
                grade])])
        (vector-ref letters final-grade)))))
```

### Upcoming work

* Due Tuesday, 2026-12-01
    * Lab: [Tree recursion](../labs/tree-recursion)
        * [Submit lab on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9129589)
        * Submit today (if you're in class)
    * Reading: [Higher-order recursive design](../readings/higher-order-recursive-design)
        * [Submit reading response on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9129600)
* Due Thursday, 2026-12-03
    * [Final project](../mps/final-project)
        * [Submit final project on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9080373)
        * No late final projects accepted!
        * Presentation submitted separately.
        * Grading is effort-based.
* Friday, 2026-12-04
    * Last new quiz day!
        * New topic: Tree recursion (today's topic)
        * New topic: Higher-order programming (Wednesday's topic)
        * Lots of redos available
        * Answer keys from pre-break coming soon
* Due Sunday, 2026-12-07
    * Project presentation decks
* Due Tuesday, 2026-12-08
    * Mini-Project redos
        * Please include a `CHANGES.txt` file with each redo
        * [Mini-project 2](../mps/mp02) third redo
            * [Submit MP2 third redo on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9080303)
        * [Mini-project 4](../mps/mp04) second redo
            * [Submit MP4 second redo on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9080300)
        * [Mini-project 5](../mps/mp05) first redo
            * [Submit MP5 first redo on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9080295)
* Friday, 2026-12-11
    * Makeup quizzes only available outside of class times.
        * 7:30--8:00 a.m. EVERYONE
        * 8:00--9:20 a.m. (for those not in Section 1)
        * 9:30--10:50 a.m. (for those not in Section 2)
        * 10:50--11:30 a.m. EVERYONE
        * 2:40--4:00 p.m. (for those not in Section 3)
        * 4:00--4:30 p.m. EVERYONE

### Upcoming activities

Scholarly

* Tuesday, 1 December 2026, Noon--1:00 p.m., White Room.
  _CS Table: Yash Gupta '20_
* Thursday, 3 December 2026, 11:00 a.m.--Noon, JRC 101.
  _Scholars' Convocation: Sherene Seikaly: From Baltimore to Beirut:
   On the Question of Palestine_
* Thursday, 3 December 2026, 6:00--9:00 p.m., JRC 101.
  _The Humanities: Then, Now, and Forever_
    * Includes dinner.

Artistic/Cultural

* Thursday, 3 December 2026, 7:30--9:00 p.m., Sebring-Lewis.
  _Jazz Ensemble: The Nutcracker Suite)_
* Friday, 4 December 2026, 7:30--9:30 p.m., The Wall.
  _One Acts_
* Saturday, 5 December 2026, 4:00--6:00 p.m., Herrick.
  _Young, Gifted, and Black Gospel Concert_
* Saturday, 5 December 2026, 4:00--6:00 p.m., Sebring-Lewis.
  _Chamber Ensemble_
* Saturday, 5 December 2026, 7:30--9:30 p.m., The Wall.
  _One Acts_

Multicultural

Peer

_Musical, theatric, sporting, academic, and similar events involving this 
section's students are welcome._

* Saturday, 5 December 2026, 10:00 a.m.--1:00 p.m., The Natatorium.
  _Grinnell Diving Invite_
    * Cheer on MO's sister!

Wellness

* Monday, 30 November 2026, 8:00--9:00 p.m., Prayer Garage in the CRSSJ.
  _Meditation Group_
* Tuesday, 1 December 2026, 12:15--12:45 p.m., GCMoA.
  _Yoga in the Museum_
* Tuesday, 1 December 2026, 4:30--6:00 p.m., Bear P103.
  _Wellness Yoga_
* Wednesday, 2 December 2026, 11:00 a.m.--1:00 p.m., JRC Lobby.
  _Mom Hugs_ (perhaps Dad Hugs, too)
* Friday, 4 December 2026, 4:00--5:00 p.m., HSSC A1231 (The Kernel).
  _De-Stress for Success_
* Friday, 4 December 2026, 5:00--7:00 p.m., JRC 101.
  _High Tea, Totes, and Bookmarks, Oh My!_

Misc

* Fill out [the mentor/tutor evaluation](https://grinnell.co1.qualtrics.com/jfe/form/SV_cYq5rm4fPdni7gG) THIS WEEK!
* Wednesday, 2 December 2026, 6:00--8:30 p.m., HSSC Auditorium.
  _Film Screening: Iowa and the Broken Circle_
* Wednesday, 2 December 2026, 6:30--8:30 p.m., JRC 101.
  _Grinnell Policy Challenge_
* Wednesday, 2 December 2026, 8:00--9:00 p.m., Science 3820.
  _Mentor Session_
* Thursday, 3 December 2026, 8:00--9:00 p.m., Science 3820.
  _Mentor Session_

### Other good things

_These do not earn tokens, but are worth your consideration._

* Saturday, 5 December 2026, 10:00 a.m.--1:00 p.m., The Natatorium.
  _Grinnell Diving Invite_

Q&A
---

### Administrative

### Project

Can we use canvas stuff for the project?

> Definitely!

Can we use animation in our project?

> Only if you are studying an animated artwork.

### Tree Recursion

### Miscellaneous

Pop Quiz Answers
----------------

1. Tree: What does `bt/r` stand for?
dfadf



2. Lists: How do you determine if a list contains more than one element
without using `length`?

3. Strings: What function extracts part of a string?

4. Lists: How would you find the smallest number in a list called `numbers`
without using explicit recursion?

5. Types: What are four types we've learned?

Pop Quiz
--------

1. Trees: How does tree recursion differ from list recursion?

2. Lists: How do we multiply every element in a list called `numbers`
   by two?

3. Strings: What does `(substring "alphabetical" 0 5)` return?

4. Anonymous functions: Rewrite `(lambda (x) (string-append "X" x))` with `l-s` or `r-s`.

5. Numbers: What does `quotient` do and what's an instance in which
it returns a different value than `/`?

Lab
---

Please get new versions of `trees.scm` and `output.scm`. They should have
today's date on them.

Note: For `binary-tree-largest`, you shouldn't have a case for the empty
tree since there is no largest value in the empty tree.

Notes
-----

_Unfortunately, we had network issues, so we did something like the lab
as a class. Here are the notes from that session._

### Exercise 1

Write a procedure, `(binary-tree-largest t)`, which finds the largest
value in a tree

```
(define binary-tree-largest
  (lambda (t)
    (cond
      [(leaf? t)
       (bt/t t)]
      [else
       (max (bt/t t)
            (binary-tree-largest (bt/l t))
            (binary-tree-largest (bt/r t)))])))
```

There's a problem with this ...

* If the tree is empty on the left or on the right, this will fail.

What's a solution to that problem? Note: Adding a case for `(empty-tree? t)`
is NOT the solution because ther eis no largest value in an empty tree

* Check if the right or left subtree is empty..

```
(define binary-tree-largest
  (lambda (t)
    (cond
      [(leaf? t)
       (bt/t t)]
      [(empty-tree? (bt/l t))
       (max (bt/t t) (binary-tree-largest (bt/r t)))]
      [(empty-tree? (bt/r t))
       (max (bt/t t) (binary-tree-largest (bt/l t)))]
      [else
       (max (bt/t t)
            (binary-tree-largest (bt/l t))
            (binary-tree-largest (bt/r t)))])))
```

### Exercise 2

Why do we have `vector->tree`?

* To convert vectors into trees.
* Turns the one-D vector into a two-D tree.
* We will need a lot of trees for our experiments. This is a fast way
  to build them.
* To give you practice reading recursive tree-building code.

Other answers, written when Sam thought he'd lost those

* We need trees. This is an easy way to build them.
* We get balanced trees.
* An example of recursive procedures that build trees.

```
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
```

What do you expect for the following?

```
;;    > (vector->tree (vector))
;;    (empty-tree)
;;    > (vector->tree (vector "a"))
;;    (leaf "a")
;;    > (vector->tree (vector "a" "b"))
;;    a           b
;;     \    or   /   [It's the second]
;;      b       a
;;    > (vector->tree (vector "a" "b" "c"))
;;        b
;;       / \
;;      a   c
;;    > (vector->tree (vector "a" "b" "c" "d" "e"))
;;       c
;;     /   \
;;    b     e [Yes, there are options. But this is what it builds.]
;;   /     /
;;  a     d
;;    > (vector->tree (vector "a" "b" "c" "d" "e" "f" "g"))
;;         d
;;       /   \
;;      b     f
;;     / \   / \
;;    a   c e   g
;; vs. (binary-tree "d" (binary-tree
```

Explain `random-tree`.

```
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

> (random-tree 5 random-id)
```

* This produces a "random" tree of a given size.
* The contents are unpredictable, since each element is generated by
  a separate call to `random-id` (at least in this call)
* The shape is also unpredictable.
* This lets us build really large unpredictable trees, which can help
  as we attempt to analyze procedures.

Why did I use `(- n left-size 1)` for the size of the right subtree?

* We have to reduce `n` or we will recurse forever.
* If we want `n` elements in the tree, and the left side has `left-size`
  elements, it might seem like we want `(- n left-size)` on the right.
  But we also have one at the root. So `(- n left-size 1)`.

Approximately how many different "shapes" do you expect to get from 
`(random-tree 5 random-digit)`?  Give a short rationale for your answer.

> We have one shape of size 0.

> We have one shape of size 1.

> We have two shapes of size 2. (root + 1 at left; root + 1 at right)

> We have five shapes of size 3. 
  Two root + 2 at left. 
  Two root + 2 at right.
  One root + 1 at left and 1 at right.

> We have fourteen shapes of size 4.

> We have 42 shapes of size 5.

### Exercise 3

Consider the following procedure.

```
;;; (vector-find vec str) -> (any-of string? boolean?)
;;;   vec : (vector-of string?)
;;;   str : string?
;;; Finds a word equal to string in vec, ignoring case.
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
                         (helper (+ pos 1)))))))])
      (helper 0))))
```

Explain, in your own words, how this procedure works.

> If starts at index 0. At each position, it compares the string at that
  position to `str`. If it matches, it returns that string. If it runs
  out of positions, it returns false.

b. Consider the following vector.

```
(define names (vector "Aardvark" "Chinchilla" "Dingo" "Emu" "Fennec Fox"
                      "Gnu" "Hippo" "Iguana" "Jackalope" "Llama" "Skink"))
```

What names do you expect the `vector-find` to look at when searching
for `"Koala"`?

> All of them, starting with "Aardvark" and continuing all the wayu
  to "Skink".

d. If the vector contains 1000 elements, how many values do you
expect to look at when searching for an element that DOES NOT APPEAR
in the vector.

> 1000. "All of 'em" 

### Exercise 4

```
(define binary-tree-contains?
  (lambda (tree val)
    (and (not (empty-tree? tree))
         (let ([root (bt/t tree)])
             (or (equal? root val)
                 (binary-tree-contains? (bt/l tree) val)
                 (binary-tree-contains? (bt/r tree) val))))))

(define bst-find
  (lambda (bst str)
    (if (empty-tree? bst)
        #f
        (let ([root (bt/t bst)])
            (cond
              [(string-ci=? str root)
               root]
              [(string-ci<? str root)
               (bst-find (bt/l bst) str)]
              [else
               (bst-find (bt/r bst) str)])))))
```

Similarities:

* Both search a tree for a value.
* Both return false when the value is not there.

Differences: 

* The first returns a Boolean (did we find it or not)
  The second returns a string (if we find it) or a Boolean (if we did not)
* The second assumes it's a binary search tree, which means that the elements
  are in alphabetical order.
* The first one has to recurse on both sides. The second one can recurse
  on only one side.

Is there a benefit to searching on only one side? "It's faster."
How much faster?

Turn this into a tree.

```
(define names (vector "Aardvark" "Chinchilla" "Dingo" "Emu" "Fennec Fox"
                      "Gnu" "Hippo" "Iguana" "Jackalope" "Llama" "Skink"))

              G
          D       J
        C  F     I  L
       A  E    H     S
```

Looking for Koala only requires three string comparisons (G, J, L, done)

If we had 1000 things in the tree, after looking at the root, we'd choose
one side or the other. We'd be down to ~500. Then 250. Then 125. Then 62.
Then 31. Then 15. Then 7. Then 3. Then 1. Then done.

