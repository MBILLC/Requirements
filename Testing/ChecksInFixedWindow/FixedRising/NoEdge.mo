within Testing.ChecksInFixedWindow.FixedRising;
model NoEdge "No rising edge in any phase"
  import P = Requirements.Types.Property;
  extends Base(
    check_(t={0.5, 0.7, 7, 7.5}),
    yCheck(t={0, 1, 6, 8, 11},
            expected={P.Undefined, P.Undecided, P.Violated, P.Undecided, P.Violated}),
    marginCheck(t={0},
                 y0={-2},
                 slope={0}),
    countRisingCheck(t={0},
                      expected={0}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>No rising edge in any phase.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>check</code>; the edges between the phases must not count</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-fixed-rising.count-rising/definition",
      "fixed-fixed-rising.margin/definition",
      "fixed-fixed-rising.verdict/definition"}));
end NoEdge;
