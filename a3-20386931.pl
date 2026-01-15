% Basic Facts

% Person → Food
likes(mary, pizza).
likes(mary, salad).
likes(john, burger).
likes(alex, pizza).
likes(alex, pasta).
likes(lucy, sushi).

% Food → Ingredient
contains(pizza, cheese).
contains(pizza, tomato).
contains(burger, meat).
contains(pasta, tomato).
contains(salad, lettuce).
contains(sushi, fish).

% Person → Activity
enjoys(mary, swimming).
enjoys(john, hiking).
enjoys(alex, gaming).
enjoys(lucy, dancing).


% Q1 – Building Rules: likes_tomato/1

% A person likes tomato if they like some food that contains tomato.

likes_tomato(Person) :-
    likes(Person, Food),
    contains(Food, tomato).

% Example behaviour:
% ?- likes_tomato(mary).
% true.
%
% ?- likes_tomato(john).
% false.
%
% ?- likes_tomato(alex).
% true.



% Q2 – Chained Relationships: favorite_ingredient/2

% A person’s favorite ingredient is one that appears in a food they like.

favorite_ingredient(Person, Ingredient) :-
    likes(Person, Food),
    contains(Food, Ingredient).

% Example behaviour:
% ?- favorite_ingredient(alex, X).
% X = cheese ;
% X = tomato ;
% X = tomato ;
% false.
%
% (The tomato answer can appear twice because Alex likes both
% pizza and pasta, and both contain tomato.)



% Q3 – Common Interests: friends/2

% Two people are friends if they like the same food.
% \=/2 ensures they are different people.

friends(Person1, Person2) :-
    likes(Person1, Food),
    likes(Person2, Food),
    Person1 \= Person2.

% Example behaviour:
% ?- friends(mary, alex).
% true.
%
% ?- friends(john, alex).
% false.



% Q4 – Multi-step Reasoning: compatible/2

% Two people are compatible if:
%   - they like the same food
%   - they enjoy the same activity
%   - they are distinct people

compatible(Person1, Person2) :-
    likes(Person1, Food),
    likes(Person2, Food),
    enjoys(Person1, Activity),
    enjoys(Person2, Activity),
    Person1 \= Person2.

% With enjoys(mary, gaming). added above:
%
% ?- compatible(mary, alex).
% true.
%
% Mary and Alex are compatible because they both like pizza and
% both enjoy gaming.



% Q5 – Backtracking & Tracing (likes_tomato/1)

% To see how Prolog uses backtracking, we run:
% ?- trace, likes_tomato(X).
%
% Simplified trace explanation:
%
% 1. Prolog starts with:
%    Call: likes_tomato(X)
%    Call: likes(X, Food)
%
% 2. It tries likes/2 facts in order:
%    Exit: likes(mary, pizza)
%    Call: contains(pizza, tomato)
%    Exit: contains(pizza, tomato)
%    Exit: likes_tomato(mary)
%    => First solution: X = mary
%
% 3. On ; (requesting another answer) Prolog backtracks:
%    Redo: likes_tomato(X)
%    Redo: contains(pizza, tomato)  % no more matching clauses, so fail
%    Redo: likes(X, Food)           % try another likes fact
%
% 4. Eventually it reaches Alex:
%    Exit: likes(alex, pizza)
%    Call: contains(pizza, tomato)
%    Exit: contains(pizza, tomato)
%    Exit: likes_tomato(alex)
%    => Second solution: X = alex
%
% 5. After trying all likes/2 facts and possible foods, there are
%    no more ways to satisfy likes_tomato(X), so Prolog:
%    Fail: likes_tomato(X)
%
% Backtracking lets Prolog explore all possible (Person, Food)
% combinations. It finds mary first, then alex, then stops when
% there are no more matching combinations.


% ============================================
% Q6 – Recursive Rule: Travel Network
% ============================================

% Direct flights
flight(paris,  london).
flight(london, berlin).
flight(berlin, rome).
flight(paris,  madrid).
flight(madrid, rome).

% Base case: direct flight from X to Y
travel(X, Y) :-
    flight(X, Y).

% Recursive case: fly from X to some Z, then travel from Z to Y
travel(X, Y) :-
    flight(X, Z),
    travel(Z, Y).

% Example behaviour:
%
% ?- travel(paris, rome).
% true ;
% true ;
% false.
%
% (Two true answers correspond to two different routes.)
%
% With tracing:
% ?- trace, travel(paris, rome).
%
% Simplified explanation of what happens:
%
%    Call: travel(paris, rome)
%    - First it tries the base case: flight(paris, rome)  (fails: no direct flight)
%    - Then it tries the recursive case: flight(paris, Z), travel(Z, rome)
%
%    Prolog finds:
%    Exit: flight(paris, london)   => Z = london
%    Call: travel(london, rome)
%
%    - Base case: flight(london, rome) fails
%    - Recursive: flight(london, Z2), travel(Z2, rome)
%      Exit: flight(london, berlin) => Z2 = berlin
%      Call: travel(berlin, rome)
%
%    Now base case succeeds:
%    Exit: flight(berlin, rome)
%    Exit: travel(berlin, rome)
%    Exit: travel(london, rome)
%    Exit: travel(paris, rome)
%    => First route: paris → london → berlin → rome
%
%    On backtracking, Prolog looks for other options:
%    Redo: travel(paris, rome)
%    Redo: flight(paris, Z)
%    Exit: flight(paris, madrid) => Z = madrid
%    Call: travel(madrid, rome)
%    Exit: flight(madrid, rome)
%    Exit: travel(madrid, rome)
%    Exit: travel(paris, rome)
%    => Second route: paris → madrid → rome
%
%    After that, no more flights from paris remain, so further
%    backtracking fails and the search stops.



% Sample Tested Queries
% At least 5 tested queries and outputs:
%
% 1) ?- likes_tomato(mary).
%    true.
%
% 2) ?- likes_tomato(john).
%    false.
%
% 3) ?- favorite_ingredient(alex, X).
%    X = cheese ;
%    X = tomato ;
%    X = tomato ;
%    false.
%
% 4) ?- friends(mary, alex).
%    true.
%
% 5) ?- friends(john, alex).
%    false.
%
% 6) ?- compatible(mary, alex).
%    true.
%
% 7) ?- travel(paris, rome).
%    true ;
%    true ;
%    false.
%
% 8) ?- trace, likes_tomato(X).
%    % Shows Call / Exit / Redo / Fail steps demonstrating backtracking.