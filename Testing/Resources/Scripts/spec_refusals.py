# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Refusal cases: the library must stop on an invalid model, with the guard's own message.

Each case is an existing test with one modifier, or a small model text where the guard sits in a function. A case passes only when the
run fails and the message of that guard is in the log. The pattern lies inside one string literal of the assert and holds no < or >.
"""

T = "Testing."
FW, SW, LB, LA, FT = T + "ChecksInFixedWindow.", T + "ChecksInSlidingWindow.", T + "LogicalBlocks.", T + "LinearAnalysis.", T + "ChecksInFixedWindow_withFFT."
B = "Requirements.Internal.SlidingWindow."
DATA = "Modelica.Utilities.Files.loadResource(\"modelica://Testing/Resources/Data/%s\")"
CASES = []          # name, class with the guard, base test, modifiers, pattern, declarations, stop time


def case(name, guard, base, mods, pattern, decl="", stop=None):
    CASES.append(dict(name=name, guard="Requirements." + guard, base=base, mods=mods, pattern=pattern, decl=decl, stop=stop))


def call(name, guard, pattern, decl):
    case(name, guard, None, "", pattern, decl, 1)


case("FixedBandDuration_Limits", "ChecksInFixedWindow.BandDuration", FW + "BandDuration.Base", "dut(durationMax=0.1)", "durationMax .{1,5} durationMin required")
case("FixedBandRising_Limits", "ChecksInFixedWindow.BandRising", FW + "BandRising.Base", "dut(nRisingMax=0)", "nRisingMin .{1,5} nRisingMax")
case("FixedWithinBand_Limits", "ChecksInFixedWindow.WithinBand", FW + "WithinBand.Base", "dut(u_max=-100)", "WithinBand: u_min .{1,5} u_max required")
case("RegionFraction_Weights", "ChecksInFixedWindow.RegionFraction", FW + "RegionFraction.Base", "dut(weight=zeros(dut.n))", "the weights must not all be zero")
case("RegionFraction_Limits", "ChecksInFixedWindow.RegionFraction", FW + "RegionFraction.Base", "dut(fractionMin=0.9, fractionMax=0.5)", "RegionFraction: fractionMin .{1,5} fractionMax required")
case("FFT_Resolution", "ChecksInFixedWindow_withFFT.Internal.get_ns", FT + "WithinAbsoluteDomain.Base", "dut(f_resolution=-1)", "f_resolution .{1,5} 0 required")
case("FFT_MaximumFrequency", "ChecksInFixedWindow_withFFT.Internal.get_ns", FT + "WithinAbsoluteDomain.Base", "dut(f_max=0.5)", "f_max .{1,5} f_resolution required")
UP, LO, UL = "upperLimit .{1,5} window required", "lowerLimit .{1,5} window required", "lowerLimit .{1,5} upperLimit required"
for c in ("MaxDuration", "MaxAccumulatedDuration"):
    case(f"Sliding{c}_Limit", "ChecksInSlidingWindow." + c, SW + c + ".Base", "dut(upperLimit=5)", UP)
for c in ("MinDuration", "MinAccumulatedDuration", "MinAccumulatedDuration2"):
    case(f"Sliding{c}_Limit", "ChecksInSlidingWindow." + c, SW + c + ".Base", "dut(lowerLimit=5)", LO)
for c in ("BandDuration", "BandAccumulatedDuration"):
    case(f"Sliding{c}_Limits", "ChecksInSlidingWindow." + c, SW + c + ".Base", "dut(lowerLimit=3.5)", UL)
    case(f"Sliding{c}_Window", "ChecksInSlidingWindow." + c, SW + c + ".Base", "dut(upperLimit=5)", UP)
case("SlidingBandRising_Limits", "ChecksInSlidingWindow.BandRising", SW + "BandRising.Base", "dut(nRisingMax=0)", "nRisingMin .{1,5} nRisingMax")
case("SlidingMaxPercentageIncrease_Small", "ChecksInSlidingWindow.MaxPercentageIncrease", SW + "MaxPercentageIncrease.Base", "dut(u_small=0)", "u_small .{1,5} 0 required")
case("LogicalWithinBand_Limits", "LogicalBlocks.WithinBand", LB + "WithinBand.Base", "dut(u_max=-5)", "u_min .{1,5} u_max required")
case("IntegerToProperty_Above", "LogicalBlocks.IntegerToProperty", LB + "IntegerToProperty.Base", "u_(table=[0, 1; 1, 5])", "cannot be converted to Property output")
case("IntegerToProperty_Below", "LogicalBlocks.IntegerToProperty", LB + "IntegerToProperty.Base", "u_(table=[0, 1; 1, 0])", "cannot be converted to Property output")
for n, v in (("Below", 0), ("Above", 5)):
    call("IntegerToPropertyFunction_" + n, "LogicalFunctions.IntegerToProperty", "cannot be converted to Property output",
         f"  Integer u = if time < 0.5 then 1 else {v} \"Input\";\n  Requirements.Types.Property y = Requirements.LogicalFunctions.IntegerToProperty(u) \"Result\";\n")
case("Every_NoDuration", "TimeLocators.Every", T + "TimeLocators.Every.Base", "dut(duration=0)", "Relationship 0 .{1,5} duration .{1,5} interval required")
case("Every_WholeInterval", "TimeLocators.Every", T + "TimeLocators.Every.Base", "dut(duration=4)", "Relationship 0 .{1,5} duration .{1,5} interval required")
case("Modes_Frequency", "LinearAnalysis.eigenvaluesOfModes", LA + "ModeTableCheck.Base", "dut(f={0, 3})", "a mode's frequency is not positive")
case("Modes_DampingNegative", "LinearAnalysis.eigenvaluesOfModes", LA + "ModeTableCheck.Base", "dut(zeta={-0.1, 0.3})", "a mode's damping ratio is not in")
case("Modes_DampingOne", "LinearAnalysis.eigenvaluesOfModes", LA + "ModeTableCheck.Base", "dut(zeta={1, 0.3})", "a mode's damping ratio is not in")
RM = "  parameter Real v[%d] = Requirements.LinearAnalysis.readModeColumn(" + DATA + ", %d, \"%s\") \"Column\";\n"
for n, f, k, col, p in (("Empty", "Empty.csv", 1, "f", " is empty"), ("NoColumn", "Modes.csv", 2, "phase", " has no column "),
                        ("TooFewRows", "Modes.csv", 3, "f", " has fewer than "), ("ShortRow", "ModesShortRow.csv", 2, "meff_x", " has no field ")):
    call("ReadModeColumn_" + n, "LinearAnalysis.readModeColumn", p, RM % (k, f, k, col))
call("Polygon_OnePoint", "Utilities.distancePointToPolygon", "Polygon must have at least 2 points",
     "  Real d = Requirements.Utilities.distancePointToPolygon({{1, 1}}, {time, 0}) \"Distance\";\n")
WINDOW = "  impure function f\n    input Real t;\n    output Real y;\n  protected\n    " + B + "Buffer b;\n    Boolean v;\n  algorithm\n    b := " + B + "init(10, 0);\n%s  end f;\n  discrete Real y(start=0, fixed=true) \"Result\";\nequation\n  when sample(0.5, 10) then\n    y = f(time);\n  end when;\n"
for n, p, body in (("FirstValue", "No value in buffer", "    v := %sfirstValue(b);\n    y := if v then 1 else 0;\n" % B), ("LastValue", "No value in buffer", "    v := %slastValue(b);\n    y := if v then 1 else 0;\n" % B),
                   ("IndexValue", "Index not in range 1", "    v := %sindexValue(b, 1);\n    y := if v then 1 else 0;\n" % B), ("IndexTime", "Index not in range 1", "    y := %sindexTime(b, 1);\n" % B)):
    call("SlidingWindow_" + n, "Internal.SlidingWindow", p, WINDOW % body)
PUSH = "".join(f"    b := {B}push(b, {t}, {v});\n" for t, v in ((1, "true"), (2, "true"), (3, "true"), (4, "false")))
for fn in ("maxDuration", "accumulatedDuration"):
    call("SlidingWindow_" + fn, "Internal.SlidingWindow", "Values in buffer not correct", WINDOW % (PUSH + f"    y := {B}{fn}(b, 5, false);\n"))
SF = T + "Sources.SignalsFromFile."
case("SignalsFromFile_NoFile", "Sources.PartialSignalsFromFile", SF + "Base", "dut(runTimeFileName=\"C:/no/such/file.csv\")", "RequirementsCsv: cannot open")
case("SignalsFromFile_AfterLastRow", "Sources.PartialSignalsFromFile", SF + "Base", "dut(extrapolateHold=false)", "is after the last row")
call("SignalsFromFile_NoColumn", "Sources.PartialSignalsFromFile", "is not in the header of",
     "  block Reader\n    extends Requirements.Sources.PartialSignalsFromFile(realNames={\"missing\"});\n    Real y = Requirements.Internal.CSV.getReal(file, 1, time, nextTimeEvent, pre(nextTimeEvent));\n"
     "  end Reader;\n  Reader dut(fileName=\"modelica://Testing/Resources/Data/Signals.csv\") \"Reader\";\n")

# Guards without a case, with the reason
OPEN = {
    "ChecksInFixedWindow_withFFT.Internal.interpolate: u out of range": "fires for a valid limit curve that starts above 0 Hz: test WithinAbsoluteDomain.LimitStartsAbove",
    "ChecksInFixedWindow_withFFT.Internal.interpolate: Table index must be increasing": "the frequencies checked lie between the first and the last point of the curve; no curve was found that reaches it",
    "ChecksInFixedWindow_withFFT.Internal.fftScaled: FFT not computed": "needs a failure inside the FFT package; get_ns only gives lengths that it accepts",
    "LinearAnalysis.modes: LAPACK dgeev failed": "needs a matrix for which the QR iteration does not converge",
}


def package():
    """The Modelica text of all cases, loaded beside the libraries by the runner; not part of the Testing package, because none of them may run."""
    out = ["package RefusalCases \"Models that must be refused\""]
    for c in CASES:
        head = f"  model {c['name']}\n"
        out.append(head + (f"    extends {c['base']}({c['mods']});\n" if c["base"] else c["decl"]) + f"  end {c['name']};")
    return "\n".join(out) + "\nend RefusalCases;\n"
