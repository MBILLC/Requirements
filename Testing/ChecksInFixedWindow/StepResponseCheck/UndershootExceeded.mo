within Testing.ChecksInFixedWindow.StepResponseCheck;
model UndershootExceeded "The undershoot of 20 % exceeds its bound of 10 %"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.Undershoot,
         bound=10),
    yCheck(t={0, 1, 1.1, 6, 10},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    value1(y0={20.0}),
    margin1(y0={-10.0}),
    margin2(y0={10.0}));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The undershoot of 20 % exceeds its bound of 10 %.</p>
<p>MC/DC role: pairs with <code>Undershoot</code>: Violated as soon as 10 % is passed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.undershoot/margin",
      "fixed-step-response-check.undershoot/value",
      "fixed-step-response-check.undershoot/verdict"}));
end UndershootExceeded;
