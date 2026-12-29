within Testing.ChecksInFixedWindow.StepResponseCheck;
model DecayRatioExceeded "The decay ratio of 0.25 exceeds its bound of 0.1"
  import P = Requirements.Types.Property;
  extends Base(
    dut(metric=Requirements.Types.StepMetric.DecayRatio,
         bound=0.1),
    yCheck(expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Satisfied}),
    value1(y0={0.25},
            tol=0.03),
    value2(tol=0.03),
    margin1(y0={-0.15},
             tol=0.03),
    margin2(y0={0.1},
             tol=0.03));
  annotation (experiment(StopTime=11, Tolerance=1e-8),
    Documentation(info="<html>
<p>The decay ratio of 0.25 exceeds its bound of 0.1.</p>
<p>MC/DC role: pairs with <code>DecayRatio</code>: the third extremum is open until the close</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-step-response-check.decay-ratio/margin",
      "fixed-step-response-check.decay-ratio/value",
      "fixed-step-response-check.decay-ratio/verdict"}));
end DecayRatioExceeded;
