within Testing.Sources.SignalsFromFile;
model RowEvents "The solver stops at every row"
  extends Base(
    dut(rowEvents=true));
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The solver stops at every row.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>rowEvents</code>: the same values</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"csv-reader.derivative/definition",
      "csv-reader.values/definition"}));
end RowEvents;
