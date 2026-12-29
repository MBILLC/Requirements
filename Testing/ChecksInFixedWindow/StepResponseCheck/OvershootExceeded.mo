within Testing.ChecksInFixedWindow.StepResponseCheck;
model OvershootExceeded "The overshoot of 40 % exceeds its bound of 30 %"
  import P = Requirements.Types.Property;
  extends Base(
    dut(bound=30),
    yCheck(t={0, 1, 2.3, 6, 10},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    margin1(y0={-10.0}),
    margin2(y0={30.0}));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The overshoot of 40 % exceeds its bound of 30 %.</p>
<p>MC/DC role: pairs with <code>Base</code>: Violated as soon as 30 % is passed</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/margin",
      "fixed-step-response-check.overshoot/value",
      "fixed-step-response-check.overshoot/verdict"}));
end OvershootExceeded;
