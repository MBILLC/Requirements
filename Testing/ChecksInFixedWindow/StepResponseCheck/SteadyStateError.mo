within Testing.ChecksInFixedWindow.StepResponseCheck;
model SteadyStateError "No error at the end of the first window, 100 % at the end of the second"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.SteadyStateError,
         bound=5),
    yCheck(expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={0.0}),
    value2(y0={100.0}),
    margin1(y0={5.0}),
    margin2(y0={-95.0}));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>No error at the end of the first window, 100 % at the end of the second.</p>
<p>MC/DC role: both outcomes of the bound at the close</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.steady-state-error/margin",
      "fixed-step-response-check.steady-state-error/value",
      "fixed-step-response-check.steady-state-error/verdict"}));
end SteadyStateError;
