within Testing.ChecksInFixedWindow.StepResponseCheck;
model SettlingBandAbsolute "An absolute band of 0.15 is left for the last time before 3.4 s"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.SettlingTime,
         bound=2.5,
         band=0.15,
         bandIsFraction=false),
    yCheck(t={0, 1, 5, 6, 8.5},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Undecided, P.Violated}),
    value1(y0={2.266667},
            tol=0.02),
    value2(y0={4.0},
            tol=0.02),
    margin1(y0={0.233333},
             tol=0.02),
    margin2(y0={-1.5},
             tol=0.02));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>An absolute band of 0.15 is left for the last time before 3.4 s.</p>
<p>MC/DC role: pairs with <code>SettlingTime</code> for <code>bandIsFraction</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.settling-time/margin",
      "fixed-step-response-check.settling-time/value",
      "fixed-step-response-check.settling-time/verdict"}));
end SettlingBandAbsolute;
