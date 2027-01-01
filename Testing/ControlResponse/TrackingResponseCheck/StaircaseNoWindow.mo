within Testing.ControlResponse.TrackingResponseCheck;
model StaircaseNoWindow "The same setpoint without a detection window"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.3, 2.3},
    y0={0, 0, 0, 2},
    slope={0, 0, 2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9},
    y0={0, 0.2, 0.4, 0.6, 0.8, 1, 1.2, 1.4, 1.6, 1.8, 2},
    slope={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.TrackingError,
    bound=0.9,
    speedMin=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1},
    expected={P.Undefined, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=4, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same setpoint without a detection window.</p>
<p>MC/DC role: pairs with <code>Staircase</code>: every step is a movement of its own, decided at the next sample; the last step has the error 0.8</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.tracking-error/verdict"}));
end StaircaseNoWindow;
