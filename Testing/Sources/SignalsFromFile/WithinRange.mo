within Testing.Sources.SignalsFromFile;
model WithinRange "The run ends inside the file's range, without extrapolation"
  extends Base(
    dut(extrapolateHold=false));
  annotation (experiment(StopTime=5.8, Tolerance=1e-8),
    Documentation(info="<html>
<p>The run ends inside the file's range, without extrapolation.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>extrapolateHold</code>; beyond the range the reader must stop the run (see the refusal cases)</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"csv-reader.derivative/definition",
      "csv-reader.values/definition"}));
end WithinRange;
