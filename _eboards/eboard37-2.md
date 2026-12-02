---
title: "EBoard 37: Higher-order functions (Section 2)"
number: 37
section: eboards
held: 2026-12-02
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

* I hate computers. And networks.
* Today is our last pop quiz.
* Please fill out [evaluation forms for the mentors and tutors](https://grinnell.co1.qualtrics.com/jfe/form/SV_cYq5rm4fPdni7gG). Please do it TODAY!
* Reminder: If you grab a quiz in one section, you may not take that quiz
  again in another section. Doing so provides you the opportunity to look
  up answers. Even if you don't do so, it also provides your subconscious
  the opportunity to mull on the problem/answers.

### Upcoming work

* Due Thursday, 2026-12-03
    * Lab: [Higher-order recursive design](../labs/higher-order-recursion)
        * [Submit lab on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9129592)
        * Submit today (if you're in class)
    * [Final project](../mps/final-project)
        * [Submit final project on Gradescope](https://www.gradescope.com/courses/1370413/assignments/9080373)
* Friday, 2026-12-04
    * Last new quiz day!
        * New topic: Tree recursion (Monday's topic)
        * New topic: Higher-order programming (today's topic)
        * Lots of redos available
        * Answer keys from pre-break coming soon
* Due Sunday, 2026-12-07
    * Project presentation decks
* Due Tuesday, 2026-12-08
    * [Project Reflection](https://www.gradescope.com/courses/1370413/assignments/9136483)
    * Readings
        * [ACM Code of Ethics](https://www.acm.org/code-of-ethics)
        * [Feynman's Error](https://www.danmunro.ca/blog/2018/11/29/feynmans-error-on-ethical-thinking-and-drifting-nbsp)
        * [Submit reading response on Gradescope](https://www.danmunro.ca/blog/2018/11/29/feynmans-error-on-ethical-thinking-and-drifting-nbsp)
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

* Thursday, 3 December 2026, 11:00 a.m.--Noon, JRC 101.
  _Scholars' Convocation: Sherene Seikaly: From Baltimore to Beirut:
   On the Question of Palestine_
* Thursday, 3 December 2026, 6:00--9:00 p.m., JRC 101.
  _The Humanities: Then, Now, and Forever_
    * Includes dinner.
* Tuesday, 8 December 2026, Noon--1:00 p.m., Whale Room.
  _CS Table: ???_
* Thursday, 10 December 2026, 4:15--5:15 p.m., Science 3821.
  _CS Extras_

Artistic/Cultural

* Thursday, 3 December 2026, 7:30--9:00 p.m., Sebring-Lewis.
  _Jazz Ensemble: The Nutcracker Suite)_
* Friday, 4 December 2026, 7:30--9:30 p.m., The Wall.
  _One Acts_
* Saturday, 5 December 2026, 4:00--6:00 p.m., Herrick.
  _Young, Gifted, and Black Gospel Concert_
* Saturday, 5 December 2026, 4:00--6:00 p.m., Sebring-Lewis.
  _Chamber Ensemble_
* Saturday, 5 December 2026, 2:00--?:?? p.m., The Wall.
  _One Acts_
* Saturday, 5 December 2026, 7:30--9:30 p.m., The Wall.
  _One Acts_
* Sunday, 6 December 2026, 2:00--3:30 p.m., Sebring-Lewis.
  _Oratorio Society: Darkness Into Light_
* Sunday, 6 December 2026, 4:00--6:30 p.m., The Wall.
  _One Acts_
* Tuesday, 8 December 2026, 7:30--8:30 p.m., Sebring-Lewis.
  _Percussion Ensemble: Flint and Steel_
* Wednesday, 9 December 2026, 1:10--2:30 p.m., Bucksbaum Rotunda.
  _Opening Reception: Graphic Medicine_
* Thursday, 10 December 2026, 7:30--8:30 p.m., Bucksbaum Rotunda.
  _Balinese Sound & Balinese Dance Ensemble_

Multicultural

* Monday, 7 December 2026, 7:00--8:30 p.m., Steiner 205.
  _Superfest Showcase_, Showing the films _4 Years in a Row_, 
  _Rubbers_, and _The Other Space_

Peer

_Musical, theatric, sporting, academic, and similar events involving this 
section's students are welcome._

* Monday, 7 December 2026, 7:30--9:00 p.m., Sebring-Lewis.
  _Grinnell Singers: To Stir All The Air Into Music_
* Friday, 11 December 2026, 5:00--8:00 p.m., Field House.
  _Indoor Track and Field Opener_

Wellness

* Monday, 30 November 2026, 8:00--9:00 p.m., Prayer Garage in the CRSSJ.
  _Meditation Group_
* Wednesday, 2 December 2026, 11:00 a.m.--1:00 p.m., JRC Lobby.
  _Mom Hugs_ (perhaps Dad Hugs, too)
* Friday, 4 December 2026, 4:00--5:00 p.m., HSSC A1231 (The Kernel).
  _De-Stress for Success_
* Friday, 4 December 2026, 5:00--7:00 p.m., JRC 101.
  _High Tea, Totes, and Bookmarks, Oh My!_
* Tuesday, 8 December 2026, 12:15--12:45 p.m., GCMoA.
  _Yoga in the Museum_
* Tuesday, 8 December 2026, 4:30--6:00 p.m., Bear P103.
  _Wellness Yoga_
* Tuesday, 8 December 2026, 5:00--8:00 p.m., HSSC North and South Atria.
  _Therapy Dogs_

Misc

* Fill out [the mentor/tutor evaluation](https://grinnell.co1.qualtrics.com/jfe/form/SV_cYq5rm4fPdni7gG) TODAY!
* Wednesday, 2 December 2026, 4:10--5:00 p.m., HSSC Global Media Event Space (HSSC N1164)
  _Study Away 1st Steps Information Session_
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

### Higher-order procedures

### Miscellaneous

Pop Quiz Answers
----------------

1. Trees: How does tree recursion differ from list recursion?

> In list recursion, we go in one direction, cdr'ing through the list.

> In tree recursion, we often (but not always) go in two directions,
  recursing on the left and right subtree.

2. Lists: How do we multiply every element in a list called `numbers`
   by two?

> `(map (l-s * 2) numbers)`

> `(map #(* 2 %1) numbers)`

> `(map (lambda (x) (* 2 x)) numbers)`

> `(let ([times2 (lambda (x) (* 2 x))]) (map times2 numbers))`

3. Strings: What does `(substring "alphabetical" 0 5)` return?

> `"alpha"`

4. Anonymous functions: Rewrite `(lambda (x) (string-append "X" x))` 
with `l-s` or `r-s`.

> `(l-s string-append "X")`

5. Numbers: What does `quotient` do and what's an instance in which
it returns a different value than `/`?

> `quotient` does integer division `(quotient 3 2)` is 1 (with a remainder
  of 1). `(/ 3 2)` is 1.5


Pop Quiz
--------

1. How do you define `left-section`? (No using `l-s` or `r-s`.)

2. Anonymous functions: Rewrite `(lambda (x) (string-append "X" x))` 
with `l-s` or `r-s`.

3. How is tail recursion different from direct recursion?

4. What is your favorite kind of pop (soda, soda pop)? You can also
say "I don't like soda/pop/soda pop."

5. What are three other words for pop? (They don't have to have the same
meaning as in "pop quiz".)

Lab
---

The correct version of the lab says "Fall 2026" at the top of the `.scm` file.

Note: The test cases for `index-of-matching` have the parameters in the
wrong order.

Note: The test cases for `index-of` are missing the octothorpe. The last
one is also incorrect.

Sorry for the bugs in the lab. That's what I get for trying to update in
the middle of class. 

Congratulations! You made it through our last lab.
