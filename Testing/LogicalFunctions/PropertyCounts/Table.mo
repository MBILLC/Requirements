within Testing.LogicalFunctions.PropertyCounts;
model Table "cardSatisfied, cardUndecided, cardViolated and cardUndefined for all 64 triples"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  constant P v[4] = {P.Violated, P.Undecided, P.Satisfied, P.Undefined} "All values of Property";
  constant Integer c[64, 3] = {{1, 1, 1}, {1, 1, 2}, {1, 1, 3}, {1, 1, 4}, {1, 2, 1}, {1, 2, 2}, {1, 2, 3}, {1, 2, 4}, {1, 3, 1}, {1, 3, 2}, {1, 3, 3}, {1, 3, 4}, {1, 4, 1}, {1, 4, 2}, {1, 4, 3}, {1, 4, 4}, {2, 1, 1}, {2, 1, 2}, {2, 1, 3}, {2, 1, 4}, {2, 2, 1}, {2, 2, 2}, {2, 2, 3}, {2, 2, 4}, {2, 3, 1}, {2, 3, 2}, {2, 3, 3}, {2, 3, 4}, {2, 4, 1}, {2, 4, 2}, {2, 4, 3}, {2, 4, 4}, {3, 1, 1}, {3, 1, 2}, {3, 1, 3}, {3, 1, 4}, {3, 2, 1}, {3, 2, 2}, {3, 2, 3}, {3, 2, 4}, {3, 3, 1}, {3, 3, 2}, {3, 3, 3}, {3, 3, 4}, {3, 4, 1}, {3, 4, 2}, {3, 4, 3}, {3, 4, 4}, {4, 1, 1}, {4, 1, 2}, {4, 1, 3}, {4, 1, 4}, {4, 2, 1}, {4, 2, 2}, {4, 2, 3}, {4, 2, 4}, {4, 3, 1}, {4, 3, 2}, {4, 3, 3}, {4, 3, 4}, {4, 4, 1}, {4, 4, 2}, {4, 4, 3}, {4, 4, 4}} "All triples, as Integer codes";
  constant Integer e[64, 4] = {{3, 0, 0, 0}, {2, 1, 0, 0}, {2, 0, 1, 0}, {2, 0, 0, 1}, {2, 1, 0, 0}, {1, 2, 0, 0}, {1, 1, 1, 0}, {1, 1, 0, 1}, {2, 0, 1, 0}, {1, 1, 1, 0}, {1, 0, 2, 0}, {1, 0, 1, 1}, {2, 0, 0, 1}, {1, 1, 0, 1}, {1, 0, 1, 1}, {1, 0, 0, 2}, {2, 1, 0, 0}, {1, 2, 0, 0}, {1, 1, 1, 0}, {1, 1, 0, 1}, {1, 2, 0, 0}, {0, 3, 0, 0}, {0, 2, 1, 0}, {0, 2, 0, 1}, {1, 1, 1, 0}, {0, 2, 1, 0}, {0, 1, 2, 0}, {0, 1, 1, 1}, {1, 1, 0, 1}, {0, 2, 0, 1}, {0, 1, 1, 1}, {0, 1, 0, 2}, {2, 0, 1, 0}, {1, 1, 1, 0}, {1, 0, 2, 0}, {1, 0, 1, 1}, {1, 1, 1, 0}, {0, 2, 1, 0}, {0, 1, 2, 0}, {0, 1, 1, 1}, {1, 0, 2, 0}, {0, 1, 2, 0}, {0, 0, 3, 0}, {0, 0, 2, 1}, {1, 0, 1, 1}, {0, 1, 1, 1}, {0, 0, 2, 1}, {0, 0, 1, 2}, {2, 0, 0, 1}, {1, 1, 0, 1}, {1, 0, 1, 1}, {1, 0, 0, 2}, {1, 1, 0, 1}, {0, 2, 0, 1}, {0, 1, 1, 1}, {0, 1, 0, 2}, {1, 0, 1, 1}, {0, 1, 1, 1}, {0, 0, 2, 1}, {0, 0, 1, 2}, {1, 0, 0, 2}, {0, 1, 0, 2}, {0, 0, 1, 2}, {0, 0, 0, 3}} "Number of each value in the triple";
  Integer nFail = sum(if Requirements.LogicalFunctions.cardViolated({v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}) == e[i, 1] and Requirements.LogicalFunctions.cardUndecided({v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}) == e[i, 2]
      and Requirements.LogicalFunctions.cardSatisfied({v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}) == e[i, 3] and Requirements.LogicalFunctions.cardUndefined({v[c[i, 1]], v[c[i, 2]], v[c[i, 3]]}) == e[i, 4] then 0 else 1 for i in 1:64) "Number of deviations from the table";
  Boolean passed = nFail == 0 "= true, if every combination agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>cardSatisfied, cardUndecided, cardViolated and cardUndefined for all 64 triples.</p>
<p>MC/DC role: every combination of the inputs</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"logic-functions.property-counts/definition"}));
end Table;
