within Testing.LogicalBlocks.FallingEdgeTerminate;
model Base "Terminates at the falling edge at 3 s"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal u_(
    y0=false,
    t={1, 3}) "True from 1 s to 3 s"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.LogicalBlocks.FallingEdgeTerminate dut(
    u=u_.y,
    delay=0) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Boolean passed = time >= 3 - 1e-6 and time < 3.3 "= true at the instant at which the run must end";
  annotation (experiment(StopTime=10, Tolerance=1e-8),
    Documentation(info="<html>
<p>Terminates at the falling edge at 3 s.</p>
<p>MC/DC role: <code>delay &lt;= 0</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-falling-edge-terminate.behaviour/definition"}));
end Base;
