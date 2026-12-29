# Testing

Tests of the Requirements library: one suite per block or function, with a variant for each condition of its decisions (MC/DC), and refusal cases for its asserts.
Every test checks itself: at its end, the variable `passed` is true. MC/DC is argued by construction. The decision table in each suite's documentation names the two tests that show each condition's effect.

**The models are generated. Change the specification, not the `.mo` files.**

| Script in `Resources/Scripts` | What it does |
|---|---|
| `spec_*.py` | The specification: stimuli, expected values, decision tables |
| `generate_tests.py` | Writes the models |
| `run_tests.py dymola\|om [REGEX]` | Runs the tests; with `--refusals`, the refusal cases |
| `seed_faults.py asserts dymola\|om` | Removes the asserts in a copy: every refusal case must stop passing |
| `seed_faults.py faults dymola\|om [REGEX]` | Puts one fault at a time into a copy of the library and runs its suite. `--seed N` draws another sample |
| `write_case_list.py` | Writes the ModCheck case list for Modelon Impact |

Under WSL, set the environment variable `WORK` to a folder on the Windows drive (`/mnt/c/...`) before `run_tests.py`: the Windows tools cannot build in the default folder, and every test then ends with `ERROR`.

## Adding a test
1. Work out the expected value from the definition, not from a run.
2. Add the variant and its row of the decision table to the specification, then run `generate_tests.py`.
3. Run the suite. If a test fails, find out whether the expected value or the library is wrong before you change either.
4. Test a value exactly at each limit, and place instants between the samples of a sampled block: seeded faults showed that most gaps were there.

## At a release
`Testing` carries the version of the library it tests. Change it in `generate_tests.py`, then run that script.

## A fault that no test notices
It is a gap in the tests or it changes no result. For a gap, add a test. If it changes no result, write the reason into `Resources/Notebooks/fault_notes.json`.
