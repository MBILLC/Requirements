within Testing.LogicalBlocks.GreaterEqualThreshold;
model Negative "A negative threshold"
  extends Base(
    dut(threshold=-2),
    yCheck(t={0, 7},
            expected={true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A negative threshold.</p>
<p>MC/DC role: pairs with <code>Base</code> for the sign of the threshold</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-greater-equal-threshold.output/definition"}));
end Negative;
