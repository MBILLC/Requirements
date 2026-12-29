within Testing.TimeLocators.AfterUntil;
model BothInitiallyTrue "Both inputs are true from the start: u2 has no rising edge yet"
  extends Base(
    u1_(y0=true,
         t={3}),
    u2_(y0=true,
         t={2, 5}),
    yCheck(t={0, 5},
            expected={true, false}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>Both inputs are true from the start: u2 has no rising edge yet.</p>
<p>MC/DC role: pairs with <code>InitiallyTrue</code>: u2 must not end the phase without a rising edge</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"locator-after-until.output/definition"}));
end BothInitiallyTrue;
