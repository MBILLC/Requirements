within Testing.LogicalFunctions.And4;
model Table "and4 for all 16 pairs"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Integer e[4, 4] = {{1, 1, 1, 1}, {1, 2, 2, 2}, {1, 2, 3, 3}, {1, 2, 3, 4}} "Expected result, as Integer code";
  Integer nFail = sum(if Integer(Requirements.LogicalFunctions.and4(v[i], v[j])) == e[i, j] then 0 else 1 for i in 1:4, j in 1:4) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>and4 for all 16 pairs.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.and4/definition"}));
end Table;
