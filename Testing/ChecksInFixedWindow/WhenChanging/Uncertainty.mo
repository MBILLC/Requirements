within Testing.ChecksInFixedWindow.WhenChanging;
model Uncertainty "With the uncertainty band"
  extends Base(
    useUncertainty=true);
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>With the uncertainty band.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>useUncertainty</code>; within the run each of <code>rhoLow &lt; 0</code> and <code>rhoHigh &gt;= 0</code> takes both values while the other holds</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-when-changing.in-band/definition",
      "fixed-when-changing.margin/definition",
      "fixed-when-changing.verdict/definition"}));
end Uncertainty;
