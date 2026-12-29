within Testing.Sources;
package SignalsFromFile "Tests of Requirements.Sources.PartialSignalsFromFile"
  extends Modelica.Icons.ExamplesPackage;
  annotation (Documentation(info="<html>
<p>Tests of <a href=\"modelica://Requirements.Sources.PartialSignalsFromFile\">Requirements.Sources.PartialSignalsFromFile</a>. Referent: the numbers in <code>Resources/Data/Signals.csv</code>: x rises from 1 to 5 in 2 s, jumps to 3 and falls to 2 at 5 s, so its derivative is 2, 0, -0.5 and 0; b and n change at 2 s and 4 s.</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Decision</th><th>Condition</th><th>shown true by</th><th>shown false by</th></tr>
<tr><td>file read</td><td>isEmpty(runTimeFileName)</td><td><code>Base</code></td><td><code>RunTimeFile</code></td></tr>
</table>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end SignalsFromFile;
