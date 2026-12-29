within Testing.LogicalFunctions.Not4;
model Table "not4 for all four values"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Integer e[4] = {3, 2, 1, 4} "Expected result, as Integer code";
  Integer nFail = sum(if Integer(Requirements.LogicalFunctions.not4(v[i])) == e[i] then 0 else 1 for i in 1:4) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>not4 for all four values.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.not4/definition"}));
end Table;
