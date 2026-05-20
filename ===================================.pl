/*====================================================
    RESTAURANT RECOMMENDATION EXPERT SYSTEM
======================================================

AI Assignment using SWI-Prolog

Features:
1. Knowledge Base
2. Rule-Based Recommendations
3. Interactive User Input
4. Expert System Reasoning

====================================================*/


:- dynamic preference/1.
:- dynamic time_of_day/1.


/*====================================================
                    MAIN PROGRAM
====================================================*/

start :-

    reset,

    nl,
    write('=========================================='), nl,
    write(' RESTAURANT RECOMMENDATION SYSTEM'), nl,
    write('=========================================='), nl,

    nl,
    write('Available Food Preferences:'), nl,
    write('- fast_food'), nl,
    write('- desi_food'), nl,
    write('- chinese'), nl,
    write('- italian'), nl,

    nl,
    write('Enter your food preference: '),

    read(Food),

    asserta(preference(Food)),

    nl,
    write('Available Time Options:'), nl,
    write('- morning'), nl,
    write('- afternoon'), nl,
    write('- evening'), nl,

    nl,
    write('Enter time of day: '),

    read(Time),

    asserta(time_of_day(Time)),

    nl,
    write('=========================================='), nl,
    write('          RECOMMENDATION'), nl,
    write('=========================================='), nl,

    recommend(Restaurant),

    write('Recommended Restaurant Type: '),
    write(Restaurant), nl,

    explain(Restaurant),

    nl.



/*====================================================
                RECOMMENDATION RULES
====================================================*/


/* Breakfast Cafe Rule */

recommend('Breakfast Cafe') :-

    time_of_day(morning), !.



/* Burger Restaurant Rule */

recommend('Burger Restaurant') :-

    preference(fast_food),
    time_of_day(evening), !.



/* Traditional Restaurant Rule */

recommend('Traditional Desi Restaurant') :-

    preference(desi_food), !.



/* Chinese Restaurant Rule */

recommend('Chinese Restaurant') :-

    preference(chinese), !.



/* Italian Restaurant Rule */

recommend('Italian Restaurant') :-

    preference(italian), !.



/* Cafe Rule */

recommend('Family Cafe') :-

    time_of_day(afternoon), !.



/* Default Rule */

recommend('General Restaurant').



/*====================================================
                    EXPLANATIONS
====================================================*/


explain('Breakfast Cafe') :-

    nl,
    write('Reason:'), nl,
    write('Morning time is best for breakfast cafes.'), nl.



explain('Burger Restaurant') :-

    nl,
    write('Reason:'), nl,
    write('You prefer fast food in the evening.'), nl.



explain('Traditional Desi Restaurant') :-

    nl,
    write('Reason:'), nl,
    write('You selected desi food preference.'), nl.



explain('Chinese Restaurant') :-

    nl,
    write('Reason:'), nl,
    write('You selected chinese food preference.'), nl.



explain('Italian Restaurant') :-

    nl,
    write('Reason:'), nl,
    write('You selected italian food preference.'), nl.



explain('Family Cafe') :-

    nl,
    write('Reason:'), nl,
    write('Afternoon is suitable for cafes and light meals.'), nl.



explain('General Restaurant') :-

    nl,
    write('Reason:'), nl,
    write('General recommendation based on your input.'), nl.



/*====================================================
                    RESET FACTS
====================================================*/

reset :-

    retract(preference(_)),
    fail.

reset :-

    retract(time_of_day(_)),
    fail.

reset.



/*====================================================
                    RUN PROGRAM

                ?- start.

====================================================*/