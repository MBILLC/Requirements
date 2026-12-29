within Testing.Utilities;
block SignalReader "Reader of the columns x (Real), b (Boolean) and n (Integer) of a file"
  extends Requirements.Sources.PartialSignalsFromFile(
    final realNames={"x"},
    final booleanNames={"b"},
    final integerNames={"n"});
  Modelica.Blocks.Interfaces.RealOutput x = Requirements.Internal.CSV.getReal(file, 1, time, nextTimeEvent, pre(nextTimeEvent)) "Column x"
    annotation (Placement(transformation(extent={{100,50},{120,70}})));
  Modelica.Blocks.Interfaces.BooleanOutput b "Column b"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
  Modelica.Blocks.Interfaces.IntegerOutput n "Column n"
    annotation (Placement(transformation(extent={{100,-70},{120,-50}})));
equation
  when {fileEvent, initial()} then
    b = Requirements.Internal.CSV.getBoolean(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
    n = Requirements.Internal.CSV.getInteger(file, 1, time, nextTimeEvent, pre(nextTimeEvent));
  end when;
  annotation (Documentation(info="<html>
<p>Extends the partial reader the way its documentation shows, with one column of each type.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end SignalReader;
