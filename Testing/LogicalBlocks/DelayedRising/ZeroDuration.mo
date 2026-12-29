within Testing.LogicalBlocks.DelayedRising;
model ZeroDuration "Without a delay the output is the input"
  extends Base(
    dut(duration=0),
    yCheck(t={0, 2, 6, 8, 9},
            expected={false, true, false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Without a delay the output is the input.</p>
<p>MC/DC role: pairs with <code>Base</code> for the elapsed time</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logical-delayed-rising.output/definition"}));
end ZeroDuration;
