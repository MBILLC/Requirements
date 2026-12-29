within Testing.Sources.SignalsFromFile;
model RunTimeFile "The file is named at run time"
  extends Base(
    dut(fileName="modelica://Testing/Resources/Data/Modes.csv",
         runTimeFileName=Modelica.Utilities.Files.loadResource("modelica://Testing/Resources/Data/Signals.csv")));
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The file is named at run time.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>runTimeFileName</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"csv-reader.derivative/definition",
      "csv-reader.values/definition"}));
end RunTimeFile;
