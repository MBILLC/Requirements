within Testing.TimeLocators.AfterUntil;
model InitiallyTrue "u1 is true from the start"
  extends Base(
    u1_(y0=true,
         t={3, 6, 7}),
    yCheck(t={0, 1, 6, 9},
            expected={true, false, true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>u1 is true from the start.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>u1</code> at initialization</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-until.output/definition"}));
end InitiallyTrue;
