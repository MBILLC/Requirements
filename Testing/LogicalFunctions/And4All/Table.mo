within Testing.LogicalFunctions.And4All;
model Table "and4All for all 64 triples and the empty vector"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Integer e[4, 4, 4] = {{{1, 1, 1, 1}, {1, 1, 1, 1}, {1, 1, 1, 1}, {1, 1, 1, 1}}, {{1, 1, 1, 1}, {1, 2, 2, 2}, {1, 2, 2, 2}, {1, 2, 2, 2}}, {{1, 1, 1, 1}, {1, 2, 2, 2}, {1, 2, 3, 3}, {1, 2, 3, 3}}, {{1, 1, 1, 1}, {1, 2, 2, 2}, {1, 2, 3, 3}, {1, 2, 3, 4}}} "Expected result, as Integer code";
  P none = Requirements.LogicalFunctions.and4All(fill(P.Satisfied, 0)) "Result for the empty vector";
  Integer nFail = sum(if Integer(Requirements.LogicalFunctions.and4All({v[i], v[j], v[k]})) == e[i, j, k] then 0 else 1 for i in 1:4, j in 1:4, k in 1:4) + (if none == P.Undefined then 0 else 1) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>and4All for all 64 triples and the empty vector.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.and4-all/definition"}));
end Table;
