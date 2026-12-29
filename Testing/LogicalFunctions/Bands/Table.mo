within Testing.LogicalFunctions.Bands;
model Table "bandAnd and bandOr for all 64 combinations of two elements"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Boolean b[4, 2] = {{false, false}, {false, true}, {true, false}, {true, true}} "All band pairs";
  constant Boolean eAnd[4, 4, 4] = {{{false, false, false, true}, {false, false, true, true}, {false, false, true, true}, {false, false, true, true}}, {{false, true, false, true}, {false, false, false, false}, {false, false, false, false}, {false, false, false, false}}, {{false, true, false, true}, {false, false, false, false}, {false, true, true, true}, {false, false, true, true}}, {{false, true, false, true}, {false, false, false, false}, {false, true, false, true}, {false, false, false, false}}} "Expected bandAnd";
  constant Boolean eOr[4, 4, 4] = {{{false, true, true, true}, {false, false, false, false}, {false, true, false, true}, {false, false, true, true}}, {{false, false, false, false}, {false, false, false, false}, {false, true, false, true}, {false, false, false, false}}, {{false, false, true, true}, {false, false, true, true}, {false, false, false, true}, {false, false, true, true}}, {{false, true, false, true}, {false, false, false, false}, {false, true, false, true}, {false, false, false, false}}} "Expected bandOr";
  Integer nFail = sum(if Requirements.LogicalFunctions.bandAnd(b[k, :], {v[i], v[j]}) == eAnd[i, j, k] and Requirements.LogicalFunctions.bandOr(b[k, :], {v[i], v[j]}) == eOr[i, j, k] then 0 else 1 for i in 1:4, j in 1:4, k in 1:4) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>bandAnd and bandOr for all 64 combinations of two elements.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.bands/definition"}));
end Table;
