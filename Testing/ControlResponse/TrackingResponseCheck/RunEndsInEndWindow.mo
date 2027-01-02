within Testing.ControlResponse.TrackingResponseCheck;
model RunEndsInEndWindow "The run ends before the window after the end point closes"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 2, 4.7, 5.2, 5.3, 7.2, 10.2},
    y0={0, 0, 1, 6.4, 5.9, 6, 6, 0},
    slope={0, 1, 2, -1, 1, 0, -2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4, 7, 10},
    y0={0, 0, 6, 6, 0},
    slope={0, 2, 0, -2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.EndOvershoot,
    bound=0.5,
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 4},
    expected={P.Undefined, P.Undecided}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The run ends before the window after the end point closes.</p>
<p>MC/DC role: pairs with <code>EndOvershoot</code> for the window: untested</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.end-overshoot/verdict"}));
end RunEndsInEndWindow;
