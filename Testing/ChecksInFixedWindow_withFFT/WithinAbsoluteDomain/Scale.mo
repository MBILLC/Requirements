within Testing.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain;
model Scale "Margin in units of a scale of 0.5"
  extends Base(
    dut(scale=0.5),
    marginCheck(y0={2/3},
                 tol=4e-3));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>Margin in units of a scale of 0.5.</p>
<p>MC/DC role: pairs with <code>Base</code>: the margin doubles</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-within-absolute-domain.margin/definition",
      "spectrum-within-absolute-domain.verdict/definition"}));
end Scale;
