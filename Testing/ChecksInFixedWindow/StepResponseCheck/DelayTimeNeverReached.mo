within Testing.ChecksInFixedWindow.StepResponseCheck;
model DelayTimeNeverReached "The second step gets no response, and the window closes before the bound of 5 s has passed"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.DelayTime,
         bound=5),
    yCheck(t={0, 1, 1.7, 6, 10},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={0.666667},
            tol=0.02),
    value2(y0={4.0},
            tol=0.02),
    margin1(y0={4.333333},
             tol=0.02),
    margin2(y0={-5.0},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The second step gets no response, and the window closes before the bound of 5 s has passed.</p>
<p>MC/DC role: pairs with <code>DelayTime</code> for <code>th &lt; 0</code> when the window closes: Violated with margin -bound, although the running value is below the bound</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.delay-time/margin",
      "fixed-step-response-check.delay-time/value",
      "fixed-step-response-check.delay-time/verdict"}));
end DelayTimeNeverReached;
