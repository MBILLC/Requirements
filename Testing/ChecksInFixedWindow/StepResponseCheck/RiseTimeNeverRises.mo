within Testing.ChecksInFixedWindow.StepResponseCheck;
model RiseTimeNeverRises "The second step gets no response: the lower level is never reached"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.RiseTime,
         bound=1),
    yCheck(t={0, 1, 1.9, 6, 10},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={0.533333},
            tol=0.02),
    value2(tol=0.02),
    margin1(y0={0.46666700000000005},
             tol=0.02),
    margin2(y0={-1.0},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The second step gets no response: the lower level is never reached.</p>
<p>MC/DC role: pairs with <code>RiseTime</code> for <code>tl2 &lt; 0</code> when the window closes: Violated with margin -bound, although the running value is 0</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.rise-time/margin",
      "fixed-step-response-check.rise-time/value",
      "fixed-step-response-check.rise-time/verdict"}));
end RiseTimeNeverRises;
