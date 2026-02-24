# Assignment 8 – Building a Family Tree in Prolog

## Project Overview

This project implements a **Family Tree Knowledge Base** using Prolog.  
The program models family relationships using logical facts and rules and demonstrates how Prolog performs inference and recursion to determine indirect relationships.

The objective of this assignment is to represent family members and their relationships, and to implement logical rules that allow querying relationships such as parent, sibling, cousin, and ancestor.

---

## Implemented Relationships

### Basic Facts
- `male/1`
- `female/1`
- `parent/2`

### Derived Rules
- `child/2`
- `father/2`
- `mother/2`
- `sibling/2`
- `brother/2`
- `sister/2`
- `grandparent/2`
- `cousin/2`

### Recursive Rules
- `ancestor/2`
- `descendant/2`

These rules allow Prolog to infer indirect and multi-generation relationships.


---

## How to Run the Program

###  Run in SWISH 

1. Go to: https://swish.swi-prolog.org/
2. Copy and paste the contents of `family_tree.pl` into the editor.
3. Click **Run**.
4. Enter queries in the query box (do NOT type `?-`).

---

##Sample Queries

### Children of John
Query:
child(X, john).
sibling(X, paul).
grandparent(X, mark).
setof(X, ancestor(X, nina), L).


