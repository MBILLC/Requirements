within Testing.ChecksInFixedWindow.StepResponseCheck;
model DecayRatio "The decay ratio of 0.25 keeps its bound of 0.5"
  extends Base(
    dut(metric=Requirements.Types.StepMetric.DecayRatio,
         bound=0.5),
    value1(y0={0.25},
            tol=0.03),
    value2(tol=0.03),
    margin1(y0={0.25},
             tol=0.03),
    margin2(y0={0.5},
             tol=0.03));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The decay ratio of 0.25 keeps its bound of 0.5.</p>
<p>MC/DC role: pairs with <code>DecayRatioExceeded</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.decay-ratio/margin",
      "fixed-step-response-check.decay-ratio/value",
      "fixed-step-response-check.decay-ratio/verdict"}));
end DecayRatio;
