within Testing.ChecksInFixedWindow.StepResponseCheck;
model DampingRatioMissed "The damping ratio of 0.215 misses its bound of 0.5"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.DampingRatio,
         bound=0.5),
    yCheck(t={0, 1, 3.5, 6, 10},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    value1(y0={0.2154537619662468},
            tol=0.02),
    value2(y0={1.0},
            tol=0.02),
    margin1(y0={-0.28454623803375323},
             tol=0.02),
    margin2(y0={0.5},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The damping ratio of 0.215 misses its bound of 0.5.</p>
<p>MC/DC role: pairs with <code>DampingRatio</code>: Violated when the second extremum has closed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.damping-ratio/margin",
      "fixed-step-response-check.damping-ratio/value",
      "fixed-step-response-check.damping-ratio/verdict"}));
end DampingRatioMissed;
