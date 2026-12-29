within Testing.ChecksInFixedWindow.StepResponseCheck;
model OvershootAbsolute "The overshoot of 0.4 against an absolute bound of 0.3"
  import P = Requirements.Types.Property;
  extends Base(
    dut(bound=0.3,
         boundIsPercent=false),
    yCheck(t={0, 1, 2.3, 6, 10},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    value1(y0={0.4},
            tol=0.02),
    value2(tol=0.02),
    margin1(y0={-0.10000000000000003},
             tol=0.02),
    margin2(y0={0.3},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The overshoot of 0.4 against an absolute bound of 0.3.</p>
<p>MC/DC role: pairs with <code>OvershootExceeded</code> for <code>boundIsPercent</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.overshoot/margin",
      "fixed-step-response-check.overshoot/value",
      "fixed-step-response-check.overshoot/verdict"}));
end OvershootAbsolute;
