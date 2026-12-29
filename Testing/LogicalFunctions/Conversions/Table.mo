within Testing.LogicalFunctions.Conversions;
model Table "The conversions between Boolean, Integer and Property"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Boolean b[2] = {false, true} "Both Booleans";
  Integer nFail = sum(if Requirements.LogicalFunctions.PropertyToInteger(v[i]) == i then 0 else 1 for i in 1:4)
    + sum(if Requirements.LogicalFunctions.IntegerToProperty(i) == v[i] then 0 else 1 for i in 1:4)
    + (if Requirements.LogicalFunctions.BooleanToProperty(true) == P.Satisfied and Requirements.LogicalFunctions.BooleanToProperty(false) == P.Violated then 0 else 1)
    + sum(if Requirements.LogicalFunctions.PropertyToBoolean(v[i], b[j], b[k]) == (if i == 3 then true elseif i == 2 then b[j] elseif i == 4 then b[k] else false) then 0 else 1 for i in 1:4, j in 1:2, k in 1:2) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>The conversions between Boolean, Integer and Property.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.conversions/definition"}));
end Table;
