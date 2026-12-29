within Testing.ChecksInFixedWindow.WithinDomain;
model NoMargin "No margin output"
  extends Base(
    computeMargin=false);
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>No margin output.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>computeMargin</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-within-domain.distance/definition",
      "fixed-within-domain.margin/absent-without-option",
      "fixed-within-domain.verdict/definition"}));
end NoMargin;
