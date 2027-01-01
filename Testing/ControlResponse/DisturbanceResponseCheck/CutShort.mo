within Testing.ControlResponse.DisturbanceResponseCheck;
model CutShort "The next disturbance comes at 2 s, before the response is back in the band"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.RealSignal u_(
    t={0, 1, 1.4, 2.2, 2.5, 3.1, 3.2},
    y0={1, 1, 0.2, 1, 1.3, 1, 0.98},
    slope={0, -2, 1, 1, -0.5, -0.2, 0}) "The response"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.RealSignal d_(
    t={0, 1, 2},
    y0={0, 1, 2},
    slope={0, 0, 0}) "The disturbance"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ControlResponse.DisturbanceRejection.DisturbanceResponseCheck dut(
    u=u_.y,
    yRef=1,
    d=d_.y,
    metric=Requirements.Types.DisturbanceMetric.RecoveryTime,
    bound=3,
    T_window=4,
    band=0.1,
    threshold=0.5,
    samplePeriod=0.01) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 6},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  discrete Integer nSatisfied(start=0, fixed=true) "Number of times the verdict became Satisfied";
  discrete Integer nViolated(start=0, fixed=true) "Number of times the verdict became Violated";
  Boolean passed = yCheck.passed and nSatisfied == 1 and nViolated == 1 "= true, if every check of this test passed";
equation
  when dut.y == P.Satisfied then
    nSatisfied = pre(nSatisfied) + 1;
  end when;
  when dut.y == P.Violated then
    nViolated = pre(nViolated) + 1;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The next disturbance comes at 2 s, before the response is back in the band.</p>
<p>MC/DC role: pairs with <code>CutShortRecovered</code> for the band at the next disturbance: Violated, although the bound of 3 s has not passed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"control-disturbance-response-check.recovery-time/verdict"}));
end CutShort;
