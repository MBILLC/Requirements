within Testing.TimeLocators.AfterFor;
model Retriggered "A second rising edge comes before the duration has run out"
  extends Base(
    dut(duration=4),
    yCheck(t={0, 2, 9},
            expected={false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>A second rising edge comes before the duration has run out.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>time &gt;= startTime + duration</code> at the second edge: the phase gets longer</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-for.output/definition"}));
end Retriggered;
