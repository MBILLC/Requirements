within Testing.LogicalFunctions.Margins;
model Table "marginAnd and marginOr for all 16 pairs of properties"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Real eAnd[4, 4] = {{-2, -2, -2, 3}, {-2, -2, -2, 3}, {-2, -2, -2, 3}, {-2, -2, -2, 0}} "Expected marginAnd of the margins 3 and -2";
  constant Real eOr[4, 4] = {{3, 3, 3, 3}, {3, 3, 3, 3}, {3, 3, 3, 3}, {-2, -2, -2, 0}} "Expected marginOr of the margins 3 and -2";
  Integer nFail = sum(if abs(Requirements.LogicalFunctions.marginAnd({3, -2}, {v[i], v[j]}) - eAnd[i, j]) < 1e-12 and abs(Requirements.LogicalFunctions.marginOr({3, -2}, {v[i], v[j]}) - eOr[i, j]) < 1e-12 then 0 else 1 for i in 1:4, j in 1:4) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>marginAnd and marginOr for all 16 pairs of properties.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.margins/definition"}));
end Table;
