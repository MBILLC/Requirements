within Testing.ChecksInFixedWindow.StepResponseCheck;
model Undershoot "The undershoot of 20 % keeps its bound of 25 %"
  extends Base(
    dut(metric=Requirements.Types.StepMetric.Undershoot,
         bound=25),
    value1(y0={20.0}),
    margin1(y0={5.0}),
    margin2(y0={25.0}));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The undershoot of 20 % keeps its bound of 25 %.</p>
<p>MC/DC role: pairs with <code>UndershootExceeded</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.undershoot/margin",
      "fixed-step-response-check.undershoot/value",
      "fixed-step-response-check.undershoot/verdict"}));
end Undershoot;
