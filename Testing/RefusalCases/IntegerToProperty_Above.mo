within Testing.RefusalCases;
model IntegerToProperty_Above "Must be refused by Requirements.LogicalBlocks.IntegerToProperty"
  extends Testing.LogicalBlocks.IntegerToProperty.Base(u_(table=[0, 1; 1, 5]));
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.LogicalBlocks.IntegerToProperty</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end IntegerToProperty_Above;
