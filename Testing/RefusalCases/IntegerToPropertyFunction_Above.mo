within Testing.RefusalCases;
model IntegerToPropertyFunction_Above "Must be refused by Requirements.LogicalFunctions.IntegerToProperty"
  Integer u = if time < 0.5 then 1 else 5 "Input";
  Requirements.Types.Property y = Requirements.LogicalFunctions.IntegerToProperty(u) "Result";
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.LogicalFunctions.IntegerToProperty</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end IntegerToPropertyFunction_Above;
