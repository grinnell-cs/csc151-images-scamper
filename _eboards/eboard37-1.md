---
title: "EBoard 37: Higher-order functions (Section 1)"
number: 37
section: eboards
held: 2026-12-02
link: false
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

* I hate computers. And networks.
* Please fill out [evaluation forms for the mentors and tutors](https://grinnell.co1.qualtrics.com/jfe/form/SV_cYq5rm4fPdni7gG)

### Upcoming work

* Due Tuesday, 2026-12-01
    * Lab: [Higher-order recursive design](../labs/higher-order-recursion)
        * [Submit lab on Gradescope]()
        * Submit today (if you're in class)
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
* Friday, 5 December 2026, 7:30--9:30 p.m., The Wall.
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

### Project

Can we use canvas stuff for the project?

> Definitely!

### Tree Recursion

### Miscellaneous

Pop Quiz Answers
----------------

Lists: How do you determine if a list contains only one element without
using `length`?

> `(and (not (null? lst)) (null? (cdr lst)))`

Strings: What function groups a bunch of strings together?

> `string-append`

Lists: How would you find the largest number in a list called `numbers`
without using explicit recursion?

> `(reduce max numbers)`

Types: What are four types we've learned?

> numbers, strings, characters, colors, drawings, lists, vectors, trees,
  canvas (sort of), 

What does `bt/l` stand for?

> `binary-tree-left`, which grabs the left subtree of a binary tree.

Pop Quiz
--------

1. Trees: How does tree recursion differ from list recursion?

2. Lists: How do we divide every element in a list called `numbers`
   by two?

3. Strings: What does `(substring "alphabetical" 3 7)` return?

4. Anonymous functions: Rewrite `(lambda (x) (string-append x "X"))` with `l-s` or `r-s`.

5. Numbers: What does `remainder` do?

Lab
---

Please get new versions of `trees.scm` and `output.scm`.

Note: For `binary-tree-largest`, you shouldn't have a case for the empty
tree since there is no largest value in the empty tree.
