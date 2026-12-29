within Testing.ChecksInFixedWindow.StepResponseCheck;
model DampingRatio "The damping ratio of 0.215 reaches its bound of 0.1; without an extremum it is 1"
  extends Base(
    dut(metric=Requirements.Types.StepMetric.DampingRatio,
         bound=0.1),
    value1(y0={0.2154537619662468},
            tol=0.02),
    value2(y0={1.0},
            tol=0.02),
    margin1(y0={0.11545376196624679},
             tol=0.02),
    margin2(y0={0.9},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The damping ratio of 0.215 reaches its bound of 0.1; without an extremum it is 1.</p>
<p>MC/DC role: pairs with <code>DampingRatioMissed</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.damping-ratio/margin",
      "fixed-step-response-check.damping-ratio/value",
      "fixed-step-response-check.damping-ratio/verdict"}));
end DampingRatio;
