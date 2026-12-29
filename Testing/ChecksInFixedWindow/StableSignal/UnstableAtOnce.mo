within Testing.ChecksInFixedWindow.StableSignal;
model UnstableAtOnce "Above the limit as soon as the window is full"
  import P = Requirements.Types.Property;
  extends Base(
    dut(upperLimit=0.4),
    yCheck(t={0, 1, 3, 5.2, 8.8, 10.2, 11, 12, 14},
            expected={P.Undefined, P.Undecided, P.Violated, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Undecided, P.Satisfied}),
    marginCheck(y0={0.4, -0.1, -0.6, 0.4, 0.4, -0.1, -0.1, 0.4}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>Above the limit as soon as the window is full.</p>
<p>MC/DC role: pairs with <code>Base</code>: the first decided verdict is Violated</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-stable-signal.margin/definition",
      "fixed-stable-signal.rate-average/definition",
      "fixed-stable-signal.verdict/definition"}));
end UnstableAtOnce;
