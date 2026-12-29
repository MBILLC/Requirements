within Testing.LogicalFunctions.BooleanVectors;
model Table "card, exists, forall, oneTrue, first and last for all vectors of three elements"
  extends Modelica.Icons.Example;
  constant Boolean b[8, 3] = {{false, false, false}, {false, false, true}, {false, true, false}, {false, true, true}, {true, false, false}, {true, false, true}, {true, true, false}, {true, true, true}} "All vectors of three elements";
  constant Integer n[8] = {0, 1, 1, 2, 1, 2, 2, 3} "Number of true elements";
  constant Boolean none[0] = fill(true, 0) "The empty vector";
  Integer nFail = sum(if Requirements.LogicalFunctions.card(b[i, :]) == n[i] then 0 else 1 for i in 1:8)
    + sum(if Requirements.LogicalFunctions.exists(b[i, :]) == (n[i] > 0) then 0 else 1 for i in 1:8)
    + sum(if Requirements.LogicalFunctions.forall(b[i, :]) == (n[i] == 3) then 0 else 1 for i in 1:8)
    + sum(if Requirements.LogicalFunctions.oneTrue(b[i, :]) == (n[i] == 1) then 0 else 1 for i in 1:8)
    + sum(if Requirements.LogicalFunctions.first(b[i, :]) == b[i, 1] and Requirements.LogicalFunctions.last(b[i, :]) == b[i, 3] then 0 else 1 for i in 1:8)
    + (if Requirements.LogicalFunctions.card(none) == 0 and not Requirements.LogicalFunctions.exists(none) and Requirements.LogicalFunctions.forall(none) then 0 else 1)
    + (if Requirements.LogicalFunctions.implies(true, true) and not Requirements.LogicalFunctions.implies(true, false) and Requirements.LogicalFunctions.implies(false, true) and Requirements.LogicalFunctions.implies(false, false) then 0 else 1) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>card, exists, forall, oneTrue, first and last for all vectors of three elements.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.boolean-vectors/definition"}));
end Table;
