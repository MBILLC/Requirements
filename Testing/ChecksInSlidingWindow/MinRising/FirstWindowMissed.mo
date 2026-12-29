within Testing.ChecksInSlidingWindow.MinRising;
model FirstWindowMissed "The minimum is 3; only two edges come in the first window"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={1, 1.5, 2, 2.5, 7, 7.5}),
    dut(nRisingMin=3),
    yCheck(t={0, 4},
            expected={P.Undecided, P.Violated}),
    marginCheck(t={0, 1, 2, 5, 6, 7, 11},
                 y0={-3, -2, -1, -2, -3, -2, -3},
                 slope={0, 0, 0, 0, 0, 0, 0}),
    nRisingCheck(t={0, 1, 2, 5, 6, 7, 11},
                  expected={0, 1, 2, 1, 0, 1, 0}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>The minimum is 3; only two edges come in the first window.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>first</code>: the verdict must become Violated when the first window is complete</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"sliding-min-rising.margin/definition",
      "sliding-min-rising.n-rising/definition",
      "sliding-min-rising.verdict/definition"}));
end FirstWindowMissed;
