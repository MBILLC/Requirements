within Testing.ChecksInFixedWindow.MaxRising;
model CountAfterPhase "countRising after a phase is the number of rising edges of that phase"
  extends Base(
    marginCheck(t={0, 2, 3, 4, 8, 9},
                 y0={2, 1, 0, -1, 2, 1},
                 slope={0, 0, 0, 0, 0, 0}),
    countRisingCheck(t={0, 2, 3, 4, 8, 9},
                      expected={0, 1, 2, 3, 0, 1}));
  annotation (experiment(StopTime=12, Tolerance=1e-8),
    Documentation(info="<html>
<p>countRising after a phase is the number of rising edges of that phase.</p>
<p>MC/DC role: the description of <code>countRising</code>, \"in the current (or last) true condition phase\", taken at its word; the other tests of this package expect 0 outside a phase</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end CountAfterPhase;
