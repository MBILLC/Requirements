within Testing.SignalAnalysis.StepResponse;
model Levels "Levels of 25 % and 75 %, absolute band of 0.15"
  extends Base(
    dut(band=0.15,
         level1=0.25,
         level2=0.75,
         bandIsFraction=false),
    tLevel1Check(y0={1.5}),
    tLevel2Check(y0={1.833333}),
    riseTimeCheck(y0={0.333333}),
    settlingTimeCheck(y0={2.266667}));
  annotation (experiment(StopTime=6, Tolerance=1e-8),
    Documentation(info="<html>
<p>Levels of 25 % and 75 %, absolute band of 0.15.</p>
<p>MC/DC role: pairs with <code>Base</code> for the levels and <code>bandIsFraction</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Levels;
