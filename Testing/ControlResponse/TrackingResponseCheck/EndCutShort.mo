within Testing.ControlResponse.TrackingResponseCheck;
model EndCutShort "The next movement starts before the response is in the band"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 4, 8.2},
    y0={0, 0, 3, 4},
    slope={0, 1, 0, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 5, 8},
    y0={0, 0, 4, 4},
    slope={0, 1, 0, 1}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.EndSettlingTime,
    bound=4,
    speedMin=0.25,
    samplePeriod=1,
    T_end=4,
    band=0.25) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 6.5, 8.5},
    expected={P.Undefined, P.Undecided, P.Violated}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The next movement starts before the response is in the band.</p>
<p>MC/DC role: pairs with <code>EndCutShortSettled</code> for the band at the next movement: Violated, although the bound of 4 s has not passed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.end-settling-time/verdict"}));
end EndCutShort;
