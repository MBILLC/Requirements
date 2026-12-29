within Testing.ChecksInFixedWindow.StableSignal;
model ShortPhase "The second phase ends before the window is full"
  import P = Requirements.Types.Property;
  extends Base(
    condition_(t={1, 11, 12, 13.5}),
    yCheck(t={0, 1, 3, 3.4, 4.6, 11, 12, 13.5},
            expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated, P.Satisfied, P.Undefined, P.Undecided, P.Undefined}));
  annotation (experiment(StopTime=16, Tolerance=1e-8),
    Documentation(info="<html>
<p>The second phase ends before the window is full.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>windowFilled</code>: Undecided to the end of the phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"fixed-stable-signal.margin/definition",
      "fixed-stable-signal.rate-average/definition",
      "fixed-stable-signal.verdict/definition"}));
end ShortPhase;
