within Testing.ChecksInFixedWindow.During;
model NoMargin "No margin output"
  extends Base(
    computeMargin=false);
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>No margin output.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>computeMargin</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-during.margin/absent-without-option",
      "fixed-during.verdict/definition"}));
end NoMargin;
