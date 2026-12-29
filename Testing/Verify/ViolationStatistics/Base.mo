within Testing.Verify.ViolationStatistics;
model Base "Four violations, one of them after a gap of 0.2 s, one after an inapplicable phase"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal p_(
    t={0, 1, 2, 3, 3.2, 4, 6, 8.5, 10, 11, 12},
    c={P.Undefined, P.Undecided, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Violated, P.Undefined}) "Stimulus of property"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal m_(
    t={0, 2, 3, 3.2, 4, 6, 7, 8.5, 11, 12},
    y0={5, 0, 0.4, 0, 2, 0, -1, 0.1, -0.5, 3},
    slope={0, -1, 0, -1, -1, -1, 0.4, 0.1, 0, 0}) "Stimulus of margin"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.Verify.ViolationStatistics dut(
    property=p_.y,
    minDuration=0,
    mergeGap=0,
    method=Requirements.Types.WorstMarginMethod.Continuous,
    useMargin=true,
    margin=m_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckInteger nCheck(
    actual=dut.nViolations,
    t={0, 2, 3.2, 6, 11},
    expected={0, 1, 2, 3, 4}) "Number of episodes"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal totalCheck(
    actual=dut.totalDuration,
    t={0, 2, 3, 3.2, 4, 6, 8.5, 11, 12},
    y0={0, 0, 1, 1, 1.8, 1.8, 4.3, 4.3, 5.3},
    slope={0, 1, 0, 1, 0, 1, 0, 1, 0}) "Total time violated"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal currentCheck(
    actual=dut.currentDuration,
    t={0, 2, 3, 3.2, 4, 6, 8.5, 11, 12},
    y0={0, 0, 0, 0, 0, 0, 0, 0, 0},
    slope={0, 1, 0, 1, 0, 1, 0, 1, 0}) "Duration of the running violation"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal longestCheck(
    actual=dut.longestDuration,
    t={0, 2, 3, 7, 8.5},
    y0={0, 0, 1, 1, 2.5},
    slope={0, 1, 0, 1, 0}) "Longest episode"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal fractionCheck(
    actual=dut.violatedFraction,
    y0={5.3/10},
    tol=1e-6,
    active=time > 13.9) "Closed form of violatedFraction"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal startCheck(
    actual=dut.tLongestStart,
    y0={6},
    tol=1e-6,
    active=time > 13.9) "Closed form of tLongestStart"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckReal worstCheck(
    actual=dut.worstMargin,
    y0={-0.9998},
    tol=0.03,
    active=time > 13.9) "Closed form of worstMargin"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckReal episodeCheck(
    actual=dut.episodeWorstMargin,
    y0={-0.5},
    tol=0.03,
    active=time > 13.9) "Closed form of episodeWorstMargin"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Boolean passed = nCheck.passed and totalCheck.passed and currentCheck.passed and longestCheck.passed and fractionCheck.passed and startCheck.passed and worstCheck.passed and episodeCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>Four violations, one of them after a gap of 0.2 s, one after an inapplicable phase.</p>
<p>MC/DC role: each output, every violation counted</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"verify-violation-statistics.current-duration/definition",
      "verify-violation-statistics.episode-worst-margin/definition",
      "verify-violation-statistics.longest-duration/definition",
      "verify-violation-statistics.n-violations/definition",
      "verify-violation-statistics.t-longest-start/definition",
      "verify-violation-statistics.total-duration/definition",
      "verify-violation-statistics.violated-fraction/definition",
      "verify-violation-statistics.worst-margin/definition"}));
end Base;
