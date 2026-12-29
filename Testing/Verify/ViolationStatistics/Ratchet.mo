within Testing.Verify.ViolationStatistics;
model Ratchet "The worst margin by the ratchet method"
  extends Base(
    dut(method=Requirements.Types.WorstMarginMethod.Ratchet));
  annotation (experiment(StopTime=14, Tolerance=1e-8),
    Documentation(info="<html>
<p>The worst margin by the ratchet method.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>method</code>: the same margins</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Ratchet;
