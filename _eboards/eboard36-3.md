---
title: "EBoard 36: Tree recursion (Section 3)"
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
* I hate computers and computer networks!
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
    * Quizzes only available outside of class times.
        * 7:30--8:00 a.m. EVERYONE
        * 8:00--9:20 a.m. (for those not in Section 1)
        * 9:30--11:00 a.m. (for those not in Section 2)
        * 11:00--11:30 a.m. EVERYONE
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

If we missed class before break, are we still responsible for the lab?

> Yes. As long as you get it in before tomorrow night, I won't charge
  a late fee.

### Project

Can we use canvas stuff for the project?

> Definitely!

### Tree Recursion

### Miscellaneous

Pop Quiz Answers
----------------

1. Trees: What does `bt/t` stand for?

> `binary-tree-top`, the element at the top of the tree.

2. Lists: How do you determine if a list contains more than one element
without using `length`?

> (and (not (null? lst)) (not (null? (cdr lst))))

3. Strings: What function extracts part of a string?

> `substring`

> `string-ref`

4. Lists: How would you find the largest number in a list called `numbers`
without using explicit recursion?

> `(reduce max numbers)`

5. Types: What are four types we've learned (other than strings)?

> numbers, characters, colors, shapes/drawings, vectors, lists, trees,
  hashes, images (for `pixel-map!`), 

Pop Quiz
--------

1. Trees: How does tree recursion differ from list recursion?

2. Lists: How do we subtract 3 from every element in a list called `numbers`?

3. Strings: What does `(substring "alphabetical" 9 12)` return?
                                   012345678901

4. Anonymous functions: Rewrite `(lambda (n) (sqr (add1 n)))` with `o`.

5. Numbers: What are three functions that "round" numbers to a neighboring
   integer?

Lab
---

Please get new versions of `trees.scm` and `output.scm`. They have
today's date on them.

Note: For `binary-tree-largest`, you shouldn't have a case for the empty
tree since there is no largest value in the empty tree.

Note: There's a bug in `vector-find`. You should add 1 to the position
rather than subtracting 1.
