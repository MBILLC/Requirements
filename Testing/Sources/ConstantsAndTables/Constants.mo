within Testing.Sources.ConstantsAndTables;
model Constants "Constants, expressions and a property table"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.Sources.RealConstant rc(
    c=2.5) "Real constant"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.Sources.IntegerConstant ic(
    c=7) "Integer constant"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.Sources.BooleanConstant bc(
    c=false) "Boolean constant"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.Sources.PropertyConstant pc(
    c=P.Undecided) "Property constant"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.Sources.RealExpression re(
    y=3*time) "Real expression"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Sources.IntegerExpression ie(
    y=if time < 2 then 4 else 5) "Integer expression"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Requirements.Sources.BooleanExpression be(
    y=time >= 2) "Boolean expression"
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
  Requirements.Sources.PropertyTable pt(
    table=[0, 4; 1, 2; 2, 3; 3, 1]) "Property table"
    annotation (Placement(transformation(extent={{-20,-30},{0,-10}})));
  Testing.Utilities.CheckReal rcCheck(
    actual=rc.y,
    y0={2.5}) "Real constant"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckInteger icCheck(
    actual=ic.y,
    t={0},
    expected={7}) "Integer constant"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Testing.Utilities.CheckBoolean bcCheck(
    actual=bc.y,
    t={0},
    expected={false}) "Boolean constant"
    annotation (Placement(transformation(extent={{40,0},{60,20}})));
  Testing.Utilities.CheckProperty pcCheck(
    actual=pc.y,
    t={0},
    expected={P.Undecided}) "Property constant"
    annotation (Placement(transformation(extent={{40,-30},{60,-10}})));
  Testing.Utilities.CheckReal reCheck(
    actual=re.y,
    slope={3}) "Real expression"
    annotation (Placement(transformation(extent={{100,60},{120,80}})));
  Testing.Utilities.CheckInteger ieCheck(
    actual=ie.y,
    t={0, 2},
    expected={4, 5}) "Integer expression"
    annotation (Placement(transformation(extent={{100,30},{120,50}})));
  Testing.Utilities.CheckBoolean beCheck(
    actual=be.y,
    t={0, 2},
    expected={false, true}) "Boolean expression"
    annotation (Placement(transformation(extent={{100,0},{120,20}})));
  Testing.Utilities.CheckProperty ptCheck(
    actual=pt.y,
    t={0, 1, 2, 3},
    expected={P.Undefined, P.Undecided, P.Satisfied, P.Violated}) "Property table"
    annotation (Placement(transformation(extent={{100,-30},{120,-10}})));
  Boolean passed = rcCheck.passed and icCheck.passed and bcCheck.passed and pcCheck.passed and reCheck.passed and ieCheck.passed and beCheck.passed and ptCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=4, Tolerance=1e-8),
    Documentation(info="<html>
<p>Constants, expressions and a property table.</p>
<p>MC/DC role: each block with a value other than its default</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"source-boolean-constant.output/definition",
      "source-boolean-expression.output/definition",
      "source-integer-constant.output/definition",
      "source-integer-expression.output/definition",
      "source-property-constant.output/definition",
      "source-property-table.output/definition",
      "source-real-constant.output/definition",
      "source-real-expression.output/definition"}));
end Constants;
