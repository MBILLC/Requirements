within Testing.ControlResponse.TrackingResponse;
model StaircaseNoWindow "The same steps without a detection window"
  extends Modelica.Icons.Example;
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
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    u={u_.y},
    r={r_.y},
    speedMin=0.5,
    samplePeriod=0.01,
    T_end=2,
    band=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal tStartCheck(
    actual=dut.tStart,
    y0={1.9},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of tStart"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal tEndCheck(
    actual=dut.tEnd,
    y0={1.9},
    tol=0.03,
    active=time > 3.9 + 0.03) "Closed form of tEnd"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckInteger nMovementsCheck(
    actual=dut.nMovements,
    t={0, 1, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8, 1.9},
    expected={0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10}) "Output nMovements"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckBoolean isMovingCheck(
    actual=dut.isMoving,
    t={0},
    expected={false}) "Output isMoving"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckBoolean endActiveCheck(
    actual=dut.endActive,
    t={0, 1, 3.9},
    expected={false, true, false}) "Output endActive"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Boolean passed = tStartCheck.passed and tEndCheck.passed and nMovementsCheck.passed and isMovingCheck.passed and endActiveCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>The same steps without a detection window.</p>
<p>MC/DC role: pairs with <code>Staircase</code>: ten movements</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-active/definition",
      "control-tracking-response.is-moving/definition",
      "control-tracking-response.n-movements/definition",
      "control-tracking-response.t-end/definition",
      "control-tracking-response.t-start/definition"}));
end StaircaseNoWindow;
