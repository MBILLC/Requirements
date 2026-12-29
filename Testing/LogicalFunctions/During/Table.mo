within Testing.LogicalFunctions.During;
model Table "during and during3 for all inputs"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  Integer nFail = (if Requirements.LogicalFunctions.during(true, true) == P.Satisfied and Requirements.LogicalFunctions.during(true, false) == P.Violated and Requirements.LogicalFunctions.during(false, true) == P.Undefined
      and Requirements.LogicalFunctions.during(false, false) == P.Undefined then 0 else 1)
    + sum(if Requirements.LogicalFunctions.during3(true, v[i]) == v[i] and Requirements.LogicalFunctions.during3(false, v[i]) == P.Undefined then 0 else 1 for i in 1:4) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>during and during3 for all inputs.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.during/definition"}));
end Table;
