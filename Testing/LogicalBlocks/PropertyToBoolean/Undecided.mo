within Testing.LogicalBlocks.PropertyToBoolean;
model Undecided "Undecided counts as true"
  extends Base(
    dut(undecided=true),
    yCheck(t={0, 1, 3, 4, 5, 7},
            expected={false, true, false, true, false, true}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Undecided counts as true.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>undecided</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-property-to-boolean.output/definition"}));
end Undecided;
