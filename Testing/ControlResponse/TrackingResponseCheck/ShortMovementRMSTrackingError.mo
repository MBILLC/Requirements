within Testing.ControlResponse.TrackingResponseCheck;
model ShortMovementRMSTrackingError "The response is 0.5 s late, and the first 3.5 s of a movement of 3 s do not count"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.5, 4.5},
    y0={0, 0, 0, 6},
    slope={0, 0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.RMSTrackingError,
    bound=0.05,
    speedMin=0.5,
    samplePeriod=0.01,
    settleTime=3.5) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0},
    expected={P.Undefined}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response is 0.5 s late, and the first 3.5 s of a movement of 3 s do not count.</p>
<p>MC/DC role: pairs with <code>ShortMovement</code> for the metric: it is not judged, so Undefined to the end</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.rms-tracking-error/verdict"}));
end ShortMovementRMSTrackingError;
