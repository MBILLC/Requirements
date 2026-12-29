within Testing.LogicalBlocks.PropertyToBoolean;
model Undefined "Undefined counts as true"
  extends Base(
    dut(undefined=true),
    yCheck(t={0, 2, 5, 6, 7}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Undefined counts as true.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>undefined</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-to-boolean.output/definition"}));
end Undefined;
