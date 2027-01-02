# Testing

Tests of the Requirements library: one suite per block or function, with a variant for each condition of its decisions (MC/DC), and refusal cases for its asserts.
Every test checks itself: at its end, the variable `passed` is true. MC/DC is argued by construction. The decision table in each suite's documentation names the two tests that show each condition's effect.

**The models are generated. Change the specification, not the `.mo` files.**

| Script in `Resources/Scripts` | What it does |
|---|---|
| `spec_*.py` | The specification: stimuli, expected values, decision tables |
| `generate_tests.py` | Writes the models, also those in `RefusalCases` |
| `run_tests.py dymola\|om\|impact [REGEX]` | Runs the tests; with `--refusals`, the refusal cases |
| `seed_faults.py asserts dymola\|om` | Removes the asserts in a copy: every refusal case must stop passing |
| `seed_faults.py faults dymola\|om [REGEX]` | Puts one fault at a time into a copy of the library and runs its suite. `--seed N` draws another sample, `--refusals` runs the refusal cases of the class too, `--like FILE --ids ...` repeats faults of an earlier result |
| `random_responses.py om\|dymola [BLOCKS]` | Compares the blocks of `ControlResponse` with a second computation of their metrics on random responses. `--seed N` draws others. A search for defects, no part of the evidence |
| `write_case_list.py` | Writes the ModCheck case list for Modelon Impact |

Under WSL, set the environment variable `WORK` to a folder on the Windows drive (`/mnt/c/...`) before `run_tests.py`: the Windows tools cannot build in the default folder, and every test then ends with `ERROR`.

## Modelon Impact
`Resources/ModCheck/Impact/regression_cases_testing_impact.yaml` lists every test and every refusal case. ModCheck runs it. A test passes when `time` and `passed` agree with the reference in `ReferenceResults/`, which Impact stored from a run in which the test passed.

A refusal case passes when the run fails with the assert's own message. Most set single values in an existing test; those that need more, such as an array or a function call, are models in `Testing.RefusalCases`. These models are invalid on purpose, so a tool that checks the whole package can report errors there.

A test that uses `delay()` needs a continuous state in the model: without one, Impact returns the delayed value late, by up to one output interval. See `SignalAnalysis.ApproximateDerivativeWithWindow`.

Run this list with `--rtol-factor 1`: the bounds of the tests assume the solver tolerance that each test states.

The workflow `regression` runs this list and the library's examples. A push to `main` runs only the cases that the change can affect; a release runs all of them. By hand: `gh workflow run regression.yml -f config=testing`, with `-f selection=all` for every test.

## Adding a test
1. Work out the expected value from the definition, not from a run.
2. Add the variant and its row of the decision table to the specification, then run `generate_tests.py`.
3. Run the suite. If a test fails, find out whether the expected value or the library is wrong before you change either.
4. Test a value exactly at each limit, and place instants between the samples of a sampled block: seeded faults showed that most gaps were there.
5. Run `write_case_list.py`, then store the reference of the new test on Impact (ModCheck's `regression_testing.py --store --case <name>`), only from a run that ends with `passed` = true. Without a reference the workflow fails.

## At a release
`Testing` carries the version of the library it tests. Change it in `generate_tests.py`, then run that script.

## A fault that no test notices
It is a gap in the tests or it changes no result. For a gap, add a test. If it changes no result, write the reason into `Resources/Notebooks/fault_notes.json`.
