# TLA+ and PlusCal — a slow, practical lecture series

Beamer slides for a course on TLA+ and PlusCal. The chapter structure follows
*Practical TLA+* (Hillel Wayne, Apress 2018), but every chapter is rebuilt
with a much slower pace: **one new idea at a time, many small everyday
examples, and every example as a runnable spec.**

```
common/preamble.tex      shared Beamer theme, code highlighting, boxes
tools/check-specs.sh     model-checks every example spec
NN-topic/slides.tex      the lecture
NN-topic/specs/*.tla     the example specs shown on the slides
NN-topic/specs/*.cfg     TLC configuration; first line "\* EXPECT: ..." says
                         which result TLC should give (many examples are buggy
                         on purpose)
```

## Building

```bash
make                      # all lectures -> NN-topic/slides.pdf
make 02-pluscal/          # one lecture
make check TLA2TOOLS=~/.local/share/tla/tla2tools.jar   # model-check all specs
```

## Installing the TLA+ tools

```bash
mkdir -p ~/.local/share/tla
curl -L -o ~/.local/share/tla/tla2tools.jar \
  https://github.com/tlaplus/tlaplus/releases/latest/download/tla2tools.jar
export TLA2TOOLS=$HOME/.local/share/tla/tla2tools.jar   # add to ~/.bashrc
```

For working through exercises, VS Code with the extension **TLA+**
(`tlaplus.vscode-ide`) is the most comfortable option. Java 11+ is required.

## Syllabus

Each lecture may only *use* concepts introduced in earlier lectures. New
concepts are introduced in the listed order.

| Dir | Book chapter | New concepts | Main examples |
|-----|--------------|--------------|---------------|
| `00-introduction` | (new) | state, behaviour, invariant, model checking, PlusCal vs TLA+, tool setup, first spec, `assert`, reading an error trace | shared bank account story, traffic light, light switch |
| `01-an-example` | 1 An Example | grows one spec in ~7 small steps: single-process algorithm, `if`, an invariant in a `.cfg`, nondeterministic input `amount \in 1..N`, *many initial states*, multiple labels = multiple steps, `process` (taster only), race condition, fix, "eventually" (taster only) | wire transfer between Alice and Bob |
| `02-pluscal` | 2 PlusCal | module layout; values: integers, strings, booleans; sets, `..`; sequences/tuples `<<>>`, `Append`, `Head`, `Tail`, `Len`, 1-based indexing; structures `[a \|-> 1]`, `r.a`; `:=`, `skip`, `if/elsif/else`, `while`, `assert`; labels and the basic label rules; nondeterminism: `x \in S` in `variables`, `either/or`, `with`; `macro` | counter, coin & dice, max of a sequence, shopping cart, coffee machine, queue at a counter |
| `03-operators-and-functions` | 3 Operators and Functions | operators `Op(x) == ...`, `define` block; `IF/THEN/ELSE`, `CASE`, `LET/IN`; logic `/\ \/ ~ => <=>`; quantifiers `\A \E`; set operations `\union \intersect \ \subseteq SUBSET UNION`, `Cardinality`, map `{f(x) : x \in S}`, filter `{x \in S : P(x)}`; `CHOOSE`; functions `[x \in S \|-> e]`, `DOMAIN`, `f[x]`, function sets `[S -> T]`, `EXCEPT`, sequences are functions; `RECURSIVE` | is-sorted, primes, unique e-mails, meeting-room overlap, grades, knapsack |
| `04-constants-models-and-imports` | 4 Constants, Models, and Imports | `CONSTANT(S)`, `ASSUME`, `.cfg` in detail (`CONSTANTS`, `INVARIANT`, `PROPERTY`), model values, sets of model values, `SYMMETRY`/`Permutations`, state-space size and choosing small models, `EXTENDS` vs `INSTANCE`, writing your own module | knapsack parameterised, bank with N accounts, cinema seat booking |
| `05-concurrency` | 5 Concurrency | `process`, process sets `process p \in S`, `self`, process-local `variables`, labels = atomicity (in depth), interleavings, `await`/`when`, deadlock and `-deadlock`, `goto`, `procedure` / `call` / `return`, `with` inside processes | lost-update counter, naive lock (flag), Peterson-like mutex, producer/consumer bounded buffer, dining philosophers (deadlock) |
| `06-temporal-logic` | 6 Temporal Logic | safety vs liveness, termination, stuttering, `[]`, `<>`, `~>`, `[]<>`, `<>[]`, `PROPERTY` in `.cfg`, weak fairness (`fair process`, `fair algorithm`), strong fairness (`fair+`, `:+` labels), why liveness needs fairness | traffic light eventually green, every request eventually answered, philosophers starving, bank "eventually consistent" |
| `07-algorithms` | 7 Algorithms | spec = "what" vs algorithm = "how"; pre/postconditions as operators; checking an algorithm against its spec for *all* inputs up to a bound; termination as liveness; integer overflow modelling | max, contains-duplicates, left-pad, binary search (with overflow bug), insertion sort, Euclid's gcd |
| `08-data-structures` | 8 Data Structures | specifying a structure as a set of all valid values; validity predicates; generating all instances; putting a structure into a reusable module | stack, queue, bounded queue, linked lists & cycle detection, binary search tree property |
| `09-state-machines` | 9 State Machines | modelling a system as a state machine; one action per transition; `either` over transitions; guards; abstract vs detailed machine (refinement taster) | door with lock, vending machine, order life cycle, simple client/server handshake |
| `10-business-logic` | 10 Business Logic | turning requirements into invariants and liveness properties; finding contradictions/gaps in requirements; adding features one at a time and re-checking | library: checkout, holds/reservations, expiry, limits |
| `11-mapreduce` | 11 MapReduce | building a larger spec incrementally; workers, reducer, assignment; failures and recovery; checking safety and liveness together; managing state space | MapReduce-style summation with worker failures |
| `appendix-a-math` | Appendix A | propositional logic, truth tables, sets, predicate logic, functions — as reference for lecture 3 | |
| `appendix-b-helper-module` | Appendix B (PT module) | building your own utility module (`Max`, `Min`, `SumSeq`, `Range`, `Count`, ...) instead of using the book's `PT` | |
| `appendix-c-pluscal-to-tla` | Appendix C | how PlusCal is translated: `VARIABLES`, `Init`, actions, primed variables, `UNCHANGED`, `pc`, `Next`, `Spec`, `vars`, fairness; writing raw TLA+ | |
