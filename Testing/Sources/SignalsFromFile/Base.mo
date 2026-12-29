within Testing.Sources.SignalsFromFile;
model Base "Interpolation, an event row, and the last row held"
  extends Modelica.Icons.Example;
  Testing.Utilities.SignalReader dut(
    fileName="modelica://Testing/Resources/Data/Signals.csv",
    extrapolateHold=true,
    rowEvents=false,
    runTimeFileName="") "Reader of the columns x, b and n"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckReal xCheck(
    actual=dut.x,
    t={0, 2, 3, 5},
    y0={1, 3, 3, 2},
    slope={2, 0, -0.5, 0},
    tol=1e-6) "Column x"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal dxCheck(
    actual=der(dut.x),
    t={0, 2, 3, 5},
    y0={2, 0, -0.5, 0},
    tol=1e-6) "Time derivative of column x"
    annotation (Placement(transformation(extent={{100,60},{120,80}})));
  Testing.Utilities.CheckBoolean bCheck(
    actual=dut.b,
    t={0, 2, 4},
    expected={false, true, false}) "Column b"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckInteger nCheck(
    actual=dut.n,
    t={0, 2, 4},
    expected={0, -3, 12}) "Column n"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Boolean passed = xCheck.passed and dxCheck.passed and bCheck.passed and nCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>Interpolation, an event row, and the last row held.</p>
<p>MC/DC role: every column type, inside and after the file's range</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"csv-reader.derivative/definition",
      "csv-reader.values/definition"}));
end Base;
