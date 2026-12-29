within Requirements.Sources;
block RealExpression "Output y is a (time-varying) Real expression"
  extends Requirements.Interfaces.PartialExpression;

  Modelica.Blocks.Interfaces.RealOutput y = 0.0 "Value of Real output"
                              annotation (Dialog,  Placement(transformation(
          extent={{200,-10},{220,10}}, rotation=0), iconTransformation(extent={{200,-10},
            {220,10}})));

  annotation(defaultComponentName="expr1",
      Icon(graphics={
        Text(
          extent={{-190,-15},{190,15}},
          lineColor={0,0,0},
          textString="%y")}),
Documentation(info="<html>
<p>
Output y is defined as an arbitrary (time-varying) Real expression
in the parameter menu.
</p>
<p>
The output <code>y</code> is declared with a <code>Dialog</code> annotation and a default binding (0.0), so the
expression is entered directly as the modifier of <code>y</code> in the parameter menu or in the declaration, for
example <code>RealExpression expr1(y = sin(2*Modelica.Constants.pi*time))</code>. The expression may refer to <code>time</code> and to any variable visible in the enclosing
model, which makes the block the simplest way to feed a model variable into a block diagram of checks without
drawing a connection. The icon (from <a href=\"modelica://Requirements.Interfaces.PartialExpression\">PartialExpression</a>)
displays the expression. Unlike <a href=\"modelica://Requirements.Sources.RealConstant\">RealConstant</a>, a literal entered here is fixed when the model is translated.
</p>

</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-200,-100},{200,
            100}}), graphics));
end RealExpression;
