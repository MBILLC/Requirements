# ModCheck regression suites for Requirements

> The library's regression suites live with the library, in this folder: case lists, the stored
> reference set and results, and the Impact workflow (`.github/workflows/regression.yml` of
> [MBILLC/Requirements](https://github.com/MBILLC/Requirements)). The library itself does not depend
> on ModCheck: only this folder uses it, as the test harness. The case names carry the prefix `MR_`.

**One reference set, stored by Modelon Impact** (ModCheck's rule since 2026-12-04, its
Documentation.md §2f). `ReferenceResults/` holds it; every tool's case list points at it with
`reference_dir: ../ReferenceResults` and keeps its own `Results/`. Reports go to the library's
`Resources/{HtmlReports,InteractiveReports,NotebookReports}/<tool folder>/` (ModCheck's
`report_root:`, stated as `../..` in each list), outside this folder and ignored by git. Per tool:

| folder | case list | tool | role |
|---|---|---|---|
| `Impact/` | `regression_cases_requirements_impact.yaml` | Modelon Impact, CVode (Radau5ODE for the `StepResponse`, `DisturbanceRejection` and `ReferenceTracking` cases) | stores the reference set (`--store`); its report is the published test report of a release |
| `Dymola/` | `regression_cases_requirements_dymola.yaml` | Dymola 2027x, Cvode (Dassl for `StepResponse_SecondOrder`, `Margin_StableSignal` and the `DisturbanceRejection` and `ReferenceTracking` cases) | cross-check against the Impact set |
| `OpenModelica/` | `regression_cases_requirements_openmodelica.yaml` | OpenModelica 1.28.0, cvode (dassl where noted) | cross-check against the Impact set |

The three lists have the same 116 cases (109 up to 0.26.0; the two `DisturbanceRejection` and the five `ReferenceTracking` cases have no stored reference yet), generated from the examples' own `experiment()`
annotations (`generate_cases_from_experiment.py`, `--variables '*.y'`: every block output, which for
this library is the requirement `Property` signals), with hand-written additions noted per case. They
differ only in tool-specific settings: solver names, a few rtols, `CheckPumpingSystem`'s 5000-point
grid in Dymola, and `terminate1.delay` on two FFT examples in Impact and OpenModelica. Every variable
a list checks is in the Impact list's `variables:`, so the one set covers all three.

Until 2026-12-04 the folder kept three sets instead: a Dymola baseline, an OpenModelica one
(`MR_OM_`), and a composite of the two for Impact, with Impact's own results where neither tool
had one. They are in the repository's history (before PR #50).

**Release report.** The published test report of a release, on the library website, is the report
of the Impact list run with ModCheck on the release's tag. Publishing the release starts that run. The report can also be
made by hand on a logged-in machine (ModCheck's HOWTO §1a) or from this repository's Actions tab; its report folder
(`Requirements/Resources/HtmlReports/Impact/` by default) is
attached to the release as `modcheck-report.zip` with `tools/attach_report.py` of
[MBILLC/Requirements-site](https://github.com/MBILLC/Requirements-site), which removes the local paths
first.

**Measured 2026-12-04** (library at PR #50 plus this change; the Impact set stored the same day
in the throwaway workspace `req-pr50`, all 109 cases; every list re-simulated at ModCheck's 100x
rtol spread against that one set):

| tool | checks | failures |
|---|---|---|
| Modelon Impact | **809/809** (109 cases) | none |
| Dymola 2027x | **808/809** | `ChecksInFixedWindow.GreaterEqual`, `greAct2.y` at the last output point only |
| OpenModelica 1.27.1 | **798/809** | 11 checks in 5 cases, below |

**Update 2026-12-29** (library 0.24.0, OpenModelica 1.28.0): OpenModelica passes **807/809**. Left are `GreaterEqual` and
`CheckHeatExchanger` (`printViolations.satisfaction`), both below; `MaxDuration`, `Episodes` and `Gating` pass now. The
Impact references of `Margin.FFT` (`fft.margin`) and `Margin.Rising` (`maxRising.margin`) were stored again after the
library fixes of 0.24.0 changed these two margins; no other signal of the two cases changed. `CheckHeatExchanger` and
`ChecksInFixedWindow.StableSignal` run at rtol 1e-8 in the OpenModelica list, so that the check run solves at 1e-6.

`GreaterEqual`: at t = 1 s, the stop time, the sine crosses zero and the condition pulse switches
in the same instant. Impact records the property Satisfied there, Dymola Violated, OpenModelica
both values at that instant. The trajectories agree everywhere else; it is an event on the stop
time, not a disagreement about the model.

The 11 of OpenModelica 1.27.1 are the open differences known since 2026-11-20 (they were failures against
the earlier Impact references too): `ChecksInSlidingWindow.MaxDuration`, `CheckHeatExchanger`
(`printViolations.satisfaction`), `ViolationStatistics.Episodes` and `Gating`, and
`ChecksInFixedWindow.GreaterEqual` as above -- discrete instants and statistics where omc and
Impact differ. The 12 `Examples.Elementary.LogicalFunctions` cases (new with PR #50) pass on all
three tools.

One case is hand-tuned in each list -- `SimplePumpingSystem.Components.PumpingSystem`, an on-off
pressure controller over 2000 s whose switching instants move with tolerance; its relay signals
are checked by accumulated |difference| at a measured tolerance. The Dymola list treats
`SimplePumpingSystem.CheckPumpingSystem`, the same controller with the requirement blocks beside
it, the same way.

**Earlier runs with the old per-tool baselines.** Dymola 2027x passed 649/649 checks against its own
references (2026-11-19, library 0.18.1, 91 cases); that run found a library bug, fixed in 0.18.1
(`StableSignal`'s `delay()` sat in conditional code, which Dymola records only while the branch is
active). The settings the lists carry from then are each explained in the case list: Dassl for
`StepResponse_SecondOrder` and `Margin_StableSignal` in Dymola, dassl for `Margin.Gated` and
`Margin.StableSignal` in OpenModelica, `CheckHeatExchanger`'s tolerance of 0.1 on its two filtered
rates, and `ChecksInFixedWindow.StableSignal`'s endpoint tolerance on `staSigOn1.margin`.

## What a pass means here

These suites test the library, not a plant, and they are regression checks. Each case
compares the examples' recorded signals, mostly the `Property` outputs of the requirement
blocks, with a stored reference. A PASS means the signal is unchanged since the reference,
within the tolerance. It does not mean the requirement is satisfied: an example whose
requirement is violated, and stays violated, passes. ModCheck does not read a requirement
verdict from these signals, or from the tool's log. *Violated / untested / satisfied* with
a margin, from requirements written as text, is Chaperone (`MBILLC/Chaperone`), which uses
ModCheck as its runner.

## The references for other tools

The npz references here are ModCheck's format. `../Testing/` exports them, on demand and
without ModCheck, for csv-compare (the MSL's `ReferenceResults` layout) and OpenModelica's
LibraryTesting, under the library's license: `python3 ../Testing/export_references.py`.
Its `README.md` explains the files and what a pass there means. The export goes to the
git-ignored `../Testing/Export/`.

## Modelon Impact

**Every example builds on OpenModelica (since 2026-10-23).** The library's `omc-fixes`
(MBILLC/Requirements: the `ChecksInSlidingWindow` when-clauses that assign the buffer record, and
the FFT-computation when-clause of `ChecksInFixedWindow_withFFT.Internal.FFT`, in algorithm
sections) lets OpenModelica 1.27.1 build and simulate the 21 examples it refused before, with the
new and the old frontend. On Modelon Impact it changes nothing: the two runs' trajectories, with
and without the change, are bit-identical on all 91 cases the suite had then.

**What Impact needs.** Impact evaluates `terminal()`
to `false`, so a requirement model there needs
`printViolations(useEvaluationTime=true)` to print its verdict; every example
carries `evaluationTime = StopTime` for that purpose. The
examples that stop through `FallingEdgeTerminate` need `terminate1.delay > 0`
for Impact to record their final verdict, which the Impact case list sets as a
modifier on the two examples concerned. The measurements are in `DEVMI_DIFFERENCES.md`, in
MBILLC/Requirements: `git show 6461488:Requirements/Resources/ModCheck/DEVMI_DIFFERENCES.md`.

**Violation statistics.** `Examples.Elementary.ViolationStatistics.Sine`, `Episodes`, `Gating` and
`RequirementLog` store the
statistics outputs, so a count, a duration or a worst margin that moves is caught like a
verdict. Two instants are not compared, `tLongestStart` and `tWorst` of the sine examples: their four
episodes are equally long and their maxima equally deep, so which one is reported moves by a period
at the 100x rtol re-simulation (the examples assert both modulo the period).

**Steady-state check example.** `Examples.SteadyState.CheckHeatExchanger`
is a case in the three lists with its variables named one by one (the three requirement properties, the outlet and
wall temperatures, the transferred heat, the two filtered rates that define "settled", `printViolations.satisfaction`):
a `"*.y"` glob would sweep in the heat exchanger's internals.

**Step-response blocks.** The two examples of
`Examples.Elementary.StepResponse` are cases in the three lists with `variables: [time, "*.y", "*.margin", "*.value"]`,
so the blocks' running metrics are references too. `SecondOrder`'s ten check blocks make 759 unknowns,
which the Dymola 2026x license refused; Dymola 2027x runs it under Dassl. Measured: the
sampled blocks restart OpenModelica's cvode at every millisecond sample and its accumulated error reads the
second-order example's peak 0.2 % low (16.27 % for 16.30) and moves with the tolerance, where dassl and ida reproduce
the closed form at 1e-6 and 1e-8 alike -- the OpenModelica list runs the two cases with `solver: dassl`;
and a sampled block whose period equals the result grid makes omc's
cvode runtime stall on a sample and an output point 1e-14 s apart, so the blocks sample at the half-periods. On
Modelon Impact's CVode has the same restart error (the peak 0.3 % low at 1e-6, 0.9 % at the comparison run's
1e-4: 28/44 checks against the dassl reference), Radau5ODE none at any tolerance -- the solver is a simulation option
of Impact's dynamic custom function, so the Impact list runs both cases with `solver: Radau5ODE` at rtol 1e-8
(the reference set is stored that way). The example's two
states carry `nominal` values (0.1 and 0.5) so the absolute tolerance is scaled to the step;
it helps CVode a little at 1e-6 and not at 1e-4.

**Margin outputs.** The eight examples of
`Examples.Elementary.Margin` are cases in the three lists with `variables: [time, "*.y", "*.margin"]`, so the
margins are references too. The examples assert inside `when sample(0, dt)` clauses with `noEvent` conditions:
Modelon Impact keeps an event-generating relation such as `abs(margin) < 1e-9` frozen between events and does not
re-evaluate it after a discrete jump of a count, and a `noEvent` assert outside a `when` is evaluated during solver
trial steps too (Dymola's root finder then fails on a stale `y` beside a crossed margin) -- at the sample instants
every value is settled on every tool. The
`RisingFrequency` case stores `maxFrequency1.y` and the margins only, because the plant's 2 Hz edges land
exactly on its sample grid, where two tools store opposite sides of an event.

## OpenModelica vs Dymola

`cross_engine_openmodelica_vs_dymola.txt` is the comparison of the **45 cases
both tools run**, every variable on the `ncp` grid, produced from `ModCheck/Resources` of a
ModCheck checkout (`R` is this folder) by

    python3 ModCheck/cross_engine.py --config $R/OpenModelica/regression_cases_requirements_openmodelica.yaml \
        --sources default,dymola

What it says:

* Every continuous signal agrees to better than **1e-4 of its range**
  (worst: `SignalAnalysis.MovingAverage` at 9.4e-5; most at 1e-13 or exactly 0).
* Every discrete signal — the Boolean conditions and checks, the `Property`
  outputs — has **identical switch instants** in both tools. The grid points
  that differ (1 to 27 per case) are exactly those instants, where the two
  tools sample opposite sides of the event; the `points_off` column counts
  them, and a switch that lands on a round time in a 0.01-step grid is why
  the `…Rising` examples show more of them than the others.
* `Components.PumpingSystem` differs at 91 of 5001 grid points: the relay
  controller's switching, tolerance-sensitive within one tool and between
  two, as its hand-tuned cases record.

No verdict is issued by that comparison — there is no reference, only two
runs — but nothing in it points at a disagreement about the models.

Rendered reports are gitignored; they go to `Requirements/Resources/HtmlReports/<tool folder>/`
(and `InteractiveReports/`, `NotebookReports/`) without any flag. To read the tools'
reports side by side, render them with `--aligned-batches`: pages are then cut
by each case's slot in the list, so the same model sits on the same page at
the same position in both, with a DISABLED or SKIPPED card where one tool
could not run it:

    R=<this folder>      # Requirements/Resources/ModCheck; run from ModCheck/Resources of a ModCheck checkout
    python3 ModCheck/regression_testing.py --config $R/Impact/regression_cases_requirements_impact.yaml --aligned-batches
    python3 ModCheck/regression_testing.py --config $R/Dymola/regression_cases_requirements_dymola.yaml --aligned-batches
    python3 ModCheck/regression_testing.py --config $R/OpenModelica/regression_cases_requirements_openmodelica.yaml --aligned-batches

To store the reference set again after a verified change (Impact only; `--case` for single cases):

    python3 ModCheck/regression_testing.py --config $R/Impact/regression_cases_requirements_impact.yaml --store

## Branches of the library

The library's `upstream-pr` branch is the library on top of `upstream/master`, for a pull request
upstream; every branch of MBILLC/Requirements is Modelica code, documentation
and this folder. The Impact suite runs from this repository's workflow `regression`, together with the tests of the package
`Testing` (`Testing/Resources/ModCheck/`):

- a push to `main` that changes a library, a case list or a reference runs the cases that the changes since the last complete
  successful run can affect (ModCheck's `--changed-since`); a change of documentation runs none;
- a release runs every case of both lists;
- by hand (Actions tab, `regression` -> Run workflow) it runs the affected cases, all cases or named ones, on the commit it is
  started on, with ModCheck at the ref it is given.
