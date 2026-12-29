within Testing.Utilities;
block CheckPropertyAtEnd "Compares a Property with its expected value in the last event of the run"
  extends Modelica.Blocks.Icons.Block;
  input Requirements.Types.Property actual "Signal under test (bind by modifier)";
  parameter Requirements.Types.Property expected "Expected value when the run ends";
equation
  when terminal() then
    assert(actual == expected, "CheckPropertyAtEnd: the value at the end of the run is not the expected one");
    Modelica.Utilities.Streams.print("CheckPropertyAtEnd: as expected");
  end when;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={Text(extent={{-90,40},{90,-40}}, textColor={0,0,0}, textString="= |")}), Documentation(info="<html>
<p>Compares a Property signal with its expected value in the last event of a run, where <code>terminal()</code> is true.</p>
<p>Dymola does not store the values of that event, so the result file cannot show this check, and it has no output
<code>passed</code>. It stops the run with an assertion if the value is wrong, and prints
<code>CheckPropertyAtEnd: as expected</code> if it is right. <code>run_tests.py</code> looks for that line: a tool that
never evaluates the event does not pass.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end CheckPropertyAtEnd;
