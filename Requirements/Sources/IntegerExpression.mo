within Requirements.Sources;
block IntegerExpression "Output y is a (time-varying) Integer expression"
  extends Requirements.Interfaces.PartialExpression;

  Modelica.Blocks.Interfaces.IntegerOutput y = 0 "Value of Integer output"
                              annotation (Dialog,  Placement(transformation(
          extent={{200,-10},{220,10}}, rotation=0)));

  annotation(defaultComponentName="expr1",
      Icon(graphics={
        Text(
          extent={{-190,-15},{190,15}},
          lineColor={0,0,0},
          textString="%y")}),
                         Documentation(info="<html>
<p>
Output y is defined as an arbitrary (time-varying) Integer expression
in the parameter menu.
</p>
<p>
The output <code>y</code> is declared with a <code>Dialog</code> annotation and a default binding (0), so the
expression is entered directly as the modifier of <code>y</code> in the parameter menu or in the declaration, for
example <code>IntegerExpression expr1(y = if time &lt; 1 then 1 else 2)</code>. The expression may refer to <code>time</code> and to any variable visible in the enclosing
model, which makes the block the simplest way to feed a model variable into a block diagram of checks without
drawing a connection. The icon (from <a href=\"modelica://Requirements.Interfaces.PartialExpression\">PartialExpression</a>)
displays the expression. Unlike <a href=\"modelica://Requirements.Sources.IntegerConstant\">IntegerConstant</a>, a literal entered here is fixed when the model is translated.
</p>

</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,
            100}}), graphics));
end IntegerExpression;
