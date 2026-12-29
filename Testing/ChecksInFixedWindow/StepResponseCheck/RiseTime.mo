within Testing.ChecksInFixedWindow.StepResponseCheck;
model RiseTime "The rise time of 0.533 s keeps its bound of 1 s; the second response stops half way"
  import P = Requirements.Types.Property;
  extends Base(
    u_(t={0, 1, 1.2, 2, 2.4, 3.2, 3.6, 4, 6, 6.5},
        y0={0, 0, -0.2, 1, 1.4, 0.8, 1.1, 1, 1, 1.5},
        slope={0, -1, 1.5, 1, -0.75, 0.75, -0.25, 0, 1, 0}),
    dut(metric=Requirements.Types.StepMetric.RiseTime,
         bound=1),
    yCheck(t={0, 1, 1.9, 6, 7.1},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={0.533333},
            tol=0.02),
    value2(y0={3.905},
            tol=0.02),
    margin1(y0={0.46666700000000005},
             tol=0.02),
    margin2(y0={-2.905},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The rise time of 0.533 s keeps its bound of 1 s; the second response stops half way.</p>
<p>MC/DC role: pairs with <code>RiseTimeExceeded</code>: Satisfied when the upper level is reached; Violated when the bound has passed since the lower level</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.rise-time/margin",
      "fixed-step-response-check.rise-time/value",
      "fixed-step-response-check.rise-time/verdict"}));
end RiseTime;
