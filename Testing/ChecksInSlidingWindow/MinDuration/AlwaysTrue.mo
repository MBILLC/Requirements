within Testing.ChecksInSlidingWindow.MinDuration;
model AlwaysTrue "Check is always true"
  import P = Requirements.Types.Property;
  extends Base(
    check_(y0=true,
            t=fill(0.0, 0)),
    yCheck(t={0, 1.3},
            expected={P.Undecided, P.Satisfied}),
    marginCheck(t={0, 4},
                 y0={-1.3, 2.7},
                 slope={1, 0}),
    maxDurationCheck(t={0, 4},
                      y0={0, 4},
                      slope={1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Check is always true.</p>
<p>MC/DC role: pairs with <code>NeverTrue</code>: the duration is limited by the window</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-min-duration.margin/definition",
      "sliding-min-duration.max-duration/definition",
      "sliding-min-duration.verdict/definition"}));
end AlwaysTrue;
