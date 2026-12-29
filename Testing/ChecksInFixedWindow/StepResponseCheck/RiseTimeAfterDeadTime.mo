within Testing.ChecksInFixedWindow.StepResponseCheck;
model RiseTimeAfterDeadTime "The response starts 2 s after the step and rises within 0.4 s, bound 1 s"
  import P = Requirements.Types.Property;
  extends Base(
    u_(t={0, 3, 3.5, 6, 6.5},
        y0={0, 0, 1, 1, 1.5},
        slope={0, 2, 0, 1, 0}),
    dut(metric=Requirements.Types.StepMetric.RiseTime,
         bound=1),
    yCheck(t={0, 1, 3.5, 6, 7.1},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={0.4},
            tol=0.02),
    value2(y0={3.905},
            tol=0.02),
    margin1(y0={0.6},
             tol=0.02),
    margin2(y0={-2.905},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The response starts 2 s after the step and rises within 0.4 s, bound 1 s.</p>
<p>MC/DC role: pairs with <code>RiseTime</code> for <code>tLevel1 &gt;= 0</code>: the time before the lower level is reached is not part of the rise time</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.rise-time/margin",
      "fixed-step-response-check.rise-time/value",
      "fixed-step-response-check.rise-time/verdict"}));
end RiseTimeAfterDeadTime;
