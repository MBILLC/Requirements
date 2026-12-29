within Testing.TimeLocators.AfterFor;
model RetriggeredInitially "The initial phase is extended by a rising edge"
  extends Base(
    u_(y0=true,
        t={1, 2, 3}),
    dut(duration=3),
    yCheck(t={0, 5},
            expected={true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The initial phase is extended by a rising edge.</p>
<p>MC/DC role: pairs with <code>InitiallyTrue</code> for the second edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-for.output/definition"}));
end RetriggeredInitially;
