within Testing.ChecksInFixedWindow.WithinDomain;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={2, 2, -4, 2, 2, -4},
                 slope={0, -2, 2, 0, -2, 2}));
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-within-domain.distance/definition",
      "fixed-within-domain.margin/definition",
      "fixed-within-domain.verdict/definition"}));
end Scale;
