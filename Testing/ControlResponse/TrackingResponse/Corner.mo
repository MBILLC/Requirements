within Testing.ControlResponse.TrackingResponse;
model Corner "A corner of 90 degrees at the speed 2, both axes with a lag of 0.5 s"
  extends Modelica.Icons.Example;
  Testing.Utilities.RealSignal r1_(
    t={0, 1, 4},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal r2_(
    t={0, 4, 7},
    y0={0, 0, 6},
    slope={0, 2, 0}) "The reference"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Modelica.Blocks.Continuous.FirstOrder u1_(
    T=0.5,
    initType=Modelica.Blocks.Types.Init.InitialState,
    u=r1_.y) "An axis with a lag of 0.5 s"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Modelica.Blocks.Continuous.FirstOrder u2_(
    T=0.5,
    initType=Modelica.Blocks.Types.Init.InitialState,
    u=r2_.y) "An axis with a lag of 0.5 s"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.ControlResponse.ReferenceTracking.TrackingResponse dut(
    n=2,
    u={u1_.y, u2_.y},
    r={r1_.y, r2_.y},
    speedMin=0.5,
    settleTime=2.5,
    T_end=2,
    band=0.2,
    samplePeriod=0.01,
    lookBack=1,
    lookAhead=0.2) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal pathErrorCheck(
    actual=dut.pathError,
    y0={exp(-1)},
    tol=0.01,
    active=time > 9.1) "Closed form of pathError"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal trackingErrorCheck(
    actual=dut.trackingError,
    y0={1},
    tol=0.01,
    active=time > 9.1) "Closed form of trackingError"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckReal speedErrorCheck(
    actual=dut.speedError,
    y0={2 - sqrt(2)},
    tol=0.01,
    active=time > 9.1) "Closed form of speedError"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckReal endOvershootCheck(
    actual=dut.endOvershoot,
    y0={0},
    tol=0.01,
    active=time > 9.1) "Closed form of endOvershoot"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal settleCheck(
    actual=dut.endSettlingTime,
    y0={0.5*log(5)},
    tol=0.02,
    active=time > 9.1) "Closed form of endSettlingTime"
    annotation (Placement(transformation(extent={{40,-60},{60,-40}})));
  Boolean passed = pathErrorCheck.passed and trackingErrorCheck.passed and speedErrorCheck.passed and endOvershootCheck.passed and settleCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=10, Tolerance=1e-8),
    Documentation(info="<html>
<p>A corner of 90 degrees at the speed 2, both axes with a lag of 0.5 s.</p>
<p>MC/DC role: pairs with <code>Paths</code>: a dynamic response; it cuts the corner by 2*0.5/e, its speed falls to 2/sqrt(2) there, and the lag does not show in the path error</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-tracking-response.end-overshoot/definition",
      "control-tracking-response.end-settling-time/definition",
      "control-tracking-response.path-error/definition",
      "control-tracking-response.speed-error/definition",
      "control-tracking-response.tracking-error/definition"}));
end Corner;
