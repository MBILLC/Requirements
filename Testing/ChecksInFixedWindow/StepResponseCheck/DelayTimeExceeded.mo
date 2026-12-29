within Testing.ChecksInFixedWindow.StepResponseCheck;
model DelayTimeExceeded "The delay time of 0.667 s exceeds its bound of 0.5 s"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.DelayTime,
         bound=0.5),
    yCheck(t={0, 1, 1.5, 6, 6.5},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Violated}),
    value1(y0={0.666667},
            tol=0.02),
    value2(y0={4.0},
            tol=0.02),
    margin1(y0={-0.166667},
             tol=0.02),
    margin2(y0={-3.5},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The delay time of 0.667 s exceeds its bound of 0.5 s.</p>
<p>MC/DC role: pairs with <code>DelayTime</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.delay-time/margin",
      "fixed-step-response-check.delay-time/value",
      "fixed-step-response-check.delay-time/verdict"}));
end DelayTimeExceeded;
