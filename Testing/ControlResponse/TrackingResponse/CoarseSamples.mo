within Testing.ControlResponse.TrackingResponse;
model CoarseSamples "The response jumps back by 1 at the end of the movement and returns along a straight line, sampled every 0.4 s: the edge of the band lies between two samples"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal u_(
    t={0, 1.1, 2.9, 7},
    y0={0, 0, 0.775, 1.8},
    slope={0, 1, 0.25, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r_(
    t={0, 1.1, 2.9},
    y0={0, 0, 1.8},
    slope={0, 1, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.BooleanSignal moving_(
    y0=false,
    t={1.1, 2.9}) "The phase in which the reference moves"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    u={u_.y},
    r={r_.y},
    samplePeriod=0.4,
    useMoving=true,
    moving=moving_.y,
    T_end=4,
    band=0.25) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal trackingErrorCheck(
    actual=dut.trackingError,
    y0={0},
    tol=0.03,
    active=time > 7.3 + 0.03) "Closed form of trackingError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal rmsTrackingErrorCheck(
    actual=dut.rmsTrackingError,
    y0={0},
    tol=0.03,
    active=time > 7.3 + 0.03) "Closed form of rmsTrackingError"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal endOvershootCheck(
    actual=dut.endOvershoot,
    y0={0},
    tol=0.03,
    active=time > 7.3 + 0.03) "Closed form of endOvershoot"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal endSettlingTimeCheck(
    actual=dut.endSettlingTime,
    y0={3},
    tol=0.03,
    active=time > 7.3 + 0.03) "Closed form of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal tStartCheck(
    actual=dut.tStart,
    y0={1.4},
    tol=0.03,
    active=time > 7.3 + 0.03) "Closed form of tStart"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Testing.Utilities.CheckReal tEndCheck(
    actual=dut.tEnd,
    y0={3},
    tol=0.03,
    active=time > 7.3 + 0.03) "Closed form of tEnd"
    annotation (Placement(transformation(extent={{40,-90},{60,-70}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1.4},
    expected={0, 1}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,-120},{60,-100}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0, 1.4, 3},
    expected={false, true, false}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-150},{60,-130}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 3, 7},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-180},{60,-160}})));
  Boolean passed = trackingErrorCheck.passed and rmsTrackingErrorCheck.passed and endOvershootCheck.passed and endSettlingTimeCheck.passed and tStartCheck.passed and tEndCheck.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=9, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response jumps back by 1 at the end of the movement and returns along a straight line, sampled every 0.4 s: the edge of the band lies between two samples.</p>
<p>MC/DC role: pairs with <code>Base</code>: without the interpolation the settling time would be 0.2 s off</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.rms-tracking-error/definition",
      "control-tracking-response.t-end/definition",
      "control-tracking-response.t-start/definition",
      "control-tracking-response.tracking-error/definition"}));
end CoarseSamples;
