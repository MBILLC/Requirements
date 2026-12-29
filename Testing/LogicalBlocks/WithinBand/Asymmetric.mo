within Testing.LogicalBlocks.WithinBand;
model Asymmetric "A band of -1.5 to 1"
  extends Base(
    dut(u_min=-1.5,
         u_max=1),
    yCheck(t={0, 2, 5, 6}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A band of -1.5 to 1.</p>
<p>MC/DC role: pairs with <code>Base</code>: each limit has its own parameter</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-within-band.output/definition"}));
end Asymmetric;
