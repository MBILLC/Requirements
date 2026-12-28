within Requirements.Sources;
block PropertyConstant "Output y is a Property parameter"
  extends Requirements.Interfaces.PartialConstant;

  parameter Requirements.Types.Property c=Requirements.Types.Property.Satisfied
    "Fixed Property output value"
    annotation(Dialog(__Dymola_compact=true, __Dymola_descriptionLabel = true),
                        choices(choice=Requirements.Types.Property.Violated
        "Violated",     choice=Requirements.Types.Property.Undecided
        "Undecided",    choice=Requirements.Types.Property.Satisfied
        "Satisfied",    choice=Requirements.Types.Property.Undefined
        "Undefined",    __Dymola_radioButtons=true));
  Requirements.Interfaces.PropertyOutput y
    "Constant Property output value"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
equation
  y = c;
  annotation (
  defaultComponentName="const1",
      Icon(graphics={
        Text(
          extent={{-90,-15},{90,15}},
          lineColor={0,0,0},
          textString="%c")}),
      Documentation(info="<html>
<p>
Output y is the <a href=\"modelica://Requirements.Types.Property\">Property</a>
constant <b>c</b> defined in the parameter menu.
</p>
<p>
The parameter menu offers the four literals Violated, Undecided, Satisfied and Undefined as radio
buttons; the default is Satisfied. The block is used to drive a property input with a fixed value, for
example a <a href=\"modelica://Requirements.Verify.Requirement\">Verify.Requirement</a> whose property is
Undecided throughout, so that it is reported as untested
(<a href=\"modelica://Requirements.Examples.Elementary.Verify.Requirement\">Examples.Elementary.Verify.Requirement</a>),
or to test a logical block of <a href=\"modelica://Requirements.LogicalBlocks\">LogicalBlocks</a> with a
constant operand. As with the other constant sources, the value is a parameter that can be changed after
the model is translated. A time-varying Property signal is generated with
<a href=\"modelica://Requirements.Sources.PropertyTable\">PropertyTable</a>.
</p>
</html>"));
end PropertyConstant;
