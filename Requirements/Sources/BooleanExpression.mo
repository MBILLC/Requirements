within Requirements.Sources;
block BooleanExpression "Output y is a (time-varying) Boolean expression"
  extends Requirements.Interfaces.PartialExpression;

  Modelica.Blocks.Interfaces.BooleanOutput y = false
    "Value of Boolean output" annotation (Dialog,  Placement(transformation(
          extent={{200,-10},{220,10}}, rotation=0)));

  annotation(defaultComponentName="expr1",
      Icon(graphics={
        Text(
          extent={{-190,-15},{190,15}},
          lineColor={0,0,0},
          textString="%y")}),
Documentation(info="<html>
<p>
Output y is defined as an arbitrary (time-varying) Boolean expression
in the parameter menu.
</p>
<p>
The output <code>y</code> is declared with a <code>Dialog</code> annotation and a default binding (false), so the
expression is entered directly as the modifier of <code>y</code> in the parameter menu or in the declaration, for
example <code>BooleanExpression expr1(y = time &gt; 1)</code>. The expression may refer to <code>time</code> and to any variable visible in the enclosing
model, which makes the block the simplest way to feed a model variable into a block diagram of checks without
drawing a connection. The icon (from <a href=\"modelica://Requirements.Interfaces.PartialExpression\">PartialExpression</a>)
displays the expression. Unlike <a href=\"modelica://Requirements.Sources.BooleanConstant\">BooleanConstant</a>, a literal entered here is fixed when the model is translated.
</p>

</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{
            200,100}}), graphics),
__CMP_Evidence(schema = "0.1", updated = "2026-12-30T02:22:31Z",
      semanticHash = "92d09ca6fd820cb0b81a14da6462dcd520ab7a0a6cc34feb503d8db18ca8d5c9",
      effects = {
        __CMP_Effect(id = "source-boolean-expression.output", provides = {"y"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "source-boolean-expression.output/definition",
            referent = "closed-form",
            statement = "The output y equals the given constant, expression or table at every check instant",
            tolerance = "exact, checked in every establishing test",
            domain = "as run: y = time >= 2",
            evidence = "report sec 3.7; Testing.Sources.ConstantsAndTables.Constants")})}));
end BooleanExpression;
