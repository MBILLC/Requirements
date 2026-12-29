within Testing.TimeLocators.AfterFor;
model InitiallyTrue "The input is true from the start"
  extends Base(
    u_(y0=true,
        t={3, 5, 6}),
    yCheck(t={0, 1.5, 5, 6.5},
            expected={true, false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>The input is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>u</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-for.output/definition"}));
end InitiallyTrue;
