within Testing.ChecksInFixedWindow.StableSignal;
model Hysteresis "Once unstable, stable again only at 0.3"
  extends Base(
    dut(h=0.4),
    yCheck(t={0, 1, 3, 3.4, 5.4, 11, 12, 14}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Once unstable, stable again only at 0.3.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>pre(unstable) and rateAverage &gt; upperLimit - h</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-stable-signal.margin/definition",
      "fixed-stable-signal.rate-average/definition",
      "fixed-stable-signal.verdict/definition"}));
end Hysteresis;
