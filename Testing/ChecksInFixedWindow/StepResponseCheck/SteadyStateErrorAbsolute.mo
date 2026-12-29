within Testing.ChecksInFixedWindow.StepResponseCheck;
model SteadyStateErrorAbsolute "As SteadyStateError, bound 0.05 in the unit of u"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.SteadyStateError,
         bound=0.05,
         boundIsPercent=false),
    yCheck(expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={0.0},
            tol=0.02),
    value2(y0={1.0},
            tol=0.02),
    margin1(y0={0.05},
             tol=0.02),
    margin2(y0={-0.95},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>As SteadyStateError, bound 0.05 in the unit of u.</p>
<p>MC/DC role: pairs with <code>SteadyStateError</code> for <code>boundIsPercent</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.steady-state-error/margin",
      "fixed-step-response-check.steady-state-error/value",
      "fixed-step-response-check.steady-state-error/verdict"}));
end SteadyStateErrorAbsolute;
