within Testing.ControlResponse.TrackingResponseCheck;
model MovingPause "The Boolean is false for one sample between two movements"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 5},
    y0={0, 0, 4},
    slope={0, 1, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1, 5},
    y0={0, 0, 4},
    slope={0, 1, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.BooleanSignal moving_(
    y0=false,
    t={1, 3, 4, 6}) "The phase in which the reference moves"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponseCheck dut(
    u={u_.y},
    r={r_.y},
    metric=Requirements.Types.TrackingMetric.EndOvershoot,
    bound=0.5,
    samplePeriod=1,
    T_end=4,
    band=0.2,
    useMoving=true,
    moving=moving_.y) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 3.5, 4.5, 6.5, 10.5},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Boolean passed = yCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=13, Tolerance=1e-8),
    Documentation(info="<html>
<p>The Boolean is false for one sample between two movements.</p>
<p>MC/DC role: pairs with <code>Moving</code>: two movements, the window after the first is cut short after one sample</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response-check.end-overshoot/verdict"}));
end MovingPause;
