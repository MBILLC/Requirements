within Testing.ChecksInFixedWindow.MaxRising;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={4, 2, 0, -2, 4, 2}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles, the verdict stays</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-max-rising.count-rising/definition",
      "fixed-max-rising.margin/definition",
      "fixed-max-rising.verdict/definition"}));
end Scale;
