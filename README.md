# TLA+ and PlusCal — a gentle introduction for practitioners

These slides teach you to find design bugs *before* you write the code. You
describe a system in PlusCal or TLA+, and the model checker TLC tries every
possible behaviour of a small version of it. This finds the bugs that tests
rarely hit: lost updates, deadlocks, and requests that never get an answer.

The slides are for programmers who are new to formal methods. The first
lectures cover the languages, the middle ones concurrency and temporal logic,
and the last ones apply it all to algorithms, data structures, state machines,
business rules and MapReduce. The appendices cover the math, a helper module,
how PlusCal is translated to TLA+, and linearizability.

The chapter structure follows *Practical TLA+* (Hillel Wayne, Apress 2018), but
every chapter is rebuilt with a much slower pace: **one new idea at a time,
many small everyday examples, and every example as a runnable spec.**

## Slides (PDF)

- [Lecture 0: Why Model Your Design?](https://cs-coa-ch.github.io/tla-plus/tla-plus-00-introduction.pdf)
- [Lecture 1: An Example](https://cs-coa-ch.github.io/tla-plus/tla-plus-01-an-example.pdf)
- [Lecture 2: PlusCal](https://cs-coa-ch.github.io/tla-plus/tla-plus-02-pluscal.pdf)
- [Lecture 3: Operators and Functions](https://cs-coa-ch.github.io/tla-plus/tla-plus-03-operators-and-functions.pdf)
- [Lecture 4: Constants, Models, and Imports](https://cs-coa-ch.github.io/tla-plus/tla-plus-04-constants-models-and-imports.pdf)
- [Lecture 5: Concurrency](https://cs-coa-ch.github.io/tla-plus/tla-plus-05-concurrency.pdf)
- [Lecture 6: Temporal Logic](https://cs-coa-ch.github.io/tla-plus/tla-plus-06-temporal-logic.pdf)
- [Lecture 7: Algorithms](https://cs-coa-ch.github.io/tla-plus/tla-plus-07-algorithms.pdf)
- [Lecture 8: Data Structures](https://cs-coa-ch.github.io/tla-plus/tla-plus-08-data-structures.pdf)
- [Lecture 9: State Machines](https://cs-coa-ch.github.io/tla-plus/tla-plus-09-state-machines.pdf)
- [Lecture 10: Business Logic](https://cs-coa-ch.github.io/tla-plus/tla-plus-10-business-logic.pdf)
- [Lecture 11: MapReduce](https://cs-coa-ch.github.io/tla-plus/tla-plus-11-mapreduce.pdf)
- [Appendix A: Just Enough Math](https://cs-coa-ch.github.io/tla-plus/tla-plus-appendix-a-math.pdf)
- [Appendix B: Writing Your Own Helper Module](https://cs-coa-ch.github.io/tla-plus/tla-plus-appendix-b-helper-module.pdf)
- [Appendix C: From PlusCal to TLA+](https://cs-coa-ch.github.io/tla-plus/tla-plus-appendix-c-pluscal-to-tla.pdf)
- [Appendix D: Linearizability](https://cs-coa-ch.github.io/tla-plus/tla-plus-appendix-d-linearizability.pdf)

To review the spec of a concurrent server, lectures 0 to 5 and Appendix D are enough.

The PDFs are rebuilt and published on every push to `main`
(see `.github/workflows/publish.yml`).

## Repository layout

```
common/preamble.tex      shared Beamer theme, code highlighting, boxes
tools/check-specs.sh     model-checks every example spec
tools/build-site.sh      collects the PDFs and an index page for GitHub Pages
NN-topic/slides.tex      the lecture
NN-topic/specs/*.tla     the example specs shown on the slides
NN-topic/specs/*.cfg     TLC configuration; first line "\* EXPECT: ..." says
                         which result TLC should give (many examples are buggy
                         on purpose)
```

## Building

```bash
make                      # all lectures -> NN-topic/tla-plus-NN-topic.pdf
make 02-pluscal/          # one lecture
make site                 # all lectures + index page -> _site/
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
| `01-an-example` | 1 An Example | grows one spec in ~7 small steps: single-process algorithm, `if`, an invariant in a `.cfg`, nondeterministic input `wanted \in 1..N`, *many initial states*, multiple labels = multiple steps, `process` (taster only), race condition, fix, "eventually" (taster only) | selling the last tickets for a concert |
| `02-pluscal` | 2 PlusCal | module layout; values: integers, strings, booleans; sets, `..`; sequences/tuples `<<>>`, `Append`, `Head`, `Tail`, `Len`, 1-based indexing; structures `[a \|-> 1]`, `r.a`; `:=`, `skip`, `if/elsif/else`, `while`, `assert`; labels and the basic label rules; nondeterminism: `x \in S` in `variables`, `either/or`, `with`; `macro` | counter, coin & dice, max of a sequence, shopping cart, coffee machine, queue at a counter |
| `03-operators-and-functions` | 3 Operators and Functions | operators `Op(x) == ...`, `define` block; `IF/THEN/ELSE`, `CASE`, `LET/IN`; logic `/\ \/ ~ => <=>`; quantifiers `\A \E`; set operations `\union \intersect \ \subseteq SUBSET UNION`, `Cardinality`, map `{f(x) : x \in S}`, filter `{x \in S : P(x)}`; `CHOOSE`; functions `[x \in S \|-> e]`, `DOMAIN`, `f[x]`, function sets `[S -> T]`, `EXCEPT`, sequences are functions; `RECURSIVE`; nested `EXCEPT`, `:>` and `@@`; `SubSeq`, `SelectSeq`, `LAMBDA` | is-sorted, primes, unique e-mails, meeting-room overlap, grades, knapsack |
| `04-constants-models-and-imports` | 4 Constants, Models, and Imports | `CONSTANT(S)`, `ASSUME`, `.cfg` in detail (`CONSTANTS`, `INVARIANT`, `PROPERTY`), model values, sets of model values, `SYMMETRY`/`Permutations`, state-space size and choosing small models, `EXTENDS` vs `INSTANCE`, writing your own module, `<-` in the `.cfg` and `MC_` modules | knapsack parameterised, bank with N accounts, cinema seat booking |
| `05-concurrency` | 5 Concurrency | `process`, process sets `process p \in S`, `self`, process-local `variables`, labels = atomicity (in depth), interleavings, `await`/`when`, deadlock and `-deadlock`, `ENABLED`, `goto`, `procedure` / `call` / `return`, `with` inside processes | lost-update counter, naive lock (flag), atomic lock, producer/consumer bounded buffer, dining philosophers (deadlock) |
| `06-temporal-logic` | 6 Temporal Logic | safety vs liveness, termination, stuttering, `[]`, `<>`, `~>`, `[]<>`, `<>[]`, `PROPERTY` in `.cfg`, weak fairness (`fair process`, `fair algorithm`), strong fairness (`fair+`, `:+` labels), why liveness needs fairness | traffic light eventually green, every request eventually answered, philosophers starving, concert tickets which all arrive in the end |
| `07-algorithms` | 7 Algorithms | spec = "what" vs algorithm = "how"; pre/postconditions as operators; checking an algorithm against its spec for *all* inputs up to a bound; termination as liveness; integer overflow modelling | max, contains-duplicates, left-pad, binary search (with overflow bug), insertion sort, Euclid's gcd |
| `08-data-structures` | 8 Data Structures | specifying a structure as a set of all valid values; validity predicates; generating all instances; putting a structure into a reusable module | stack, queue, bounded queue, linked lists & cycle detection, binary search tree property |
| `09-state-machines` | 9 State Machines | modelling a system as a state machine; one action per transition; `either` over transitions; guards; abstract vs detailed machine (refinement taster) | door with lock, vending machine, order life cycle, simple client/server handshake |
| `10-business-logic` | 10 Business Logic | turning requirements into invariants and liveness properties; finding contradictions/gaps in requirements; adding features one at a time and re-checking | a family with wishes: asking a parent, changing a wish, asking both parents, a jar with money |
| `11-mapreduce` | 11 MapReduce | building a larger spec incrementally; workers, reducer, assignment; failures and recovery; checking safety and liveness together; managing state space | MapReduce-style summation with worker failures |
| `appendix-a-math` | Appendix A | propositional logic, truth tables, sets, predicate logic, functions — as reference for lecture 3 | |
| `appendix-b-helper-module` | Appendix B (PT module) | building your own utility module (`Max`, `Min`, `SumSeq`, `Range`, `Count`, ...) instead of using the book's `PT` | |
| `appendix-c-pluscal-to-tla` | Appendix C | how PlusCal is translated: `VARIABLES`, `Init`, actions, primed variables, `UNCHANGED`, `pc`, `Next`, `Spec`, `vars`, fairness; writing raw TLA+ | |
| `appendix-d-linearizability` | (new) | what "correct answers" means for concurrent requests; linearizability as an invariant: sequential specification, all orders which respect time; reading its error traces; testing the invariant itself. Needs only lectures 0 to 5 | server which counts likes: race, atomic fix, stale cache |
