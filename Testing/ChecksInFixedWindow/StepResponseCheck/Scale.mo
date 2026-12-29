within Testing.ChecksInFixedWindow.StepResponseCheck;
model Scale "Margin in units of a scale of 10"
  extends Base(
    dut(scale=10),
    margin1(y0={1.0}),
    margin2(y0={5.0}));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 10.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin is a tenth</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/margin",
      "fixed-step-response-check.overshoot/value",
      "fixed-step-response-check.overshoot/verdict"}));
end Scale;
