within Testing.ChecksInFixedWindow.StepResponseCheck;
model DecayRatioEarly "A fourth extremum closes the third one"
  import P = Requirements.Types.Property;
  extends Base(
    u_(t={0, 1, 1.2, 2, 2.4, 3.2, 3.6, 4, 4.2},
        y0={0, 0, -0.2, 1, 1.4, 0.8, 1.1, 0.95, 1},
        slope={0, -1, 1.5, 1, -0.75, 0.75, -0.375, 0.25, 0}),
    dut(metric=Requirements.Types.StepMetric.DecayRatio,
         bound=0.1),
    yCheck(t={0, 1, 3.9, 6, 10},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    value1(y0={0.25},
            tol=0.03),
    value2(tol=0.03),
    margin1(y0={-0.15},
             tol=0.03),
    margin2(y0={0.1},
             tol=0.03));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>A fourth extremum closes the third one.</p>
<p>MC/DC role: pairs with <code>DecayRatioExceeded</code> for <code>neClosed &gt;= 3</code>: Violated before the close</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.decay-ratio/margin",
      "fixed-step-response-check.decay-ratio/value",
      "fixed-step-response-check.decay-ratio/verdict"}));
end DecayRatioEarly;
