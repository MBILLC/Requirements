within Requirements.LogicalBlocks;
block FallingEdgeTerminate
  "Terminate simulation when a falling edge of the input u occurs"
  parameter String text = "Simulation terminated explicitely"
    "Shown when simulation is terminated";
  parameter SI.Time delay = 0
    "> 0: terminate this long after the edge instead of at it (a tool that does not store the edge's own event values at termination, e.g. Modelon Impact, then still records them)"
    annotation(Dialog(tab="Advanced"));
  Modelica.Blocks.Interfaces.BooleanInput u
    "Falling edge of this input terminates the simulation"
    annotation (Placement(transformation(extent={{-140,-20},{-100,20}})));
protected
  discrete SI.Time t_stop(start=-1, fixed=true) "Termination instant when delay > 0";
equation
  when not u then
    t_stop = time + delay;
    if delay <= 0 then
      terminate(text);
    end if;
  end when;
  when delay > 0 and pre(t_stop) >= 0 and time >= pre(t_stop) then
    terminate(text);
  end when;
  annotation (defaultComponentName = "terminate1", Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                               Text(
          extent={{-150,60},{150,100}},
          lineColor={175,175,175},
          textString="%name"),
       Rectangle(
          extent={{-100,50},{100,-50}},
          lineColor={0,0,0},
          lineThickness=5.0,
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          borderPattern=BorderPattern.Raised),
        Line(points={{-84,30},{-24,30},{-24,-2},{88,-2}},
                                                        color={255,0,255}),
        Polygon(
          points={{-24,-8},{-30,-26},{-18,-26},{-24,-8}},
          lineColor={255,0,0},
          fillColor={255,0,0},
          fillPattern=FillPattern.Solid),
        Line(points={{-24,-26},{-24,-44}},
                                         color={255,0,0}),
        Text(
          extent={{-10,-8},{90,-42}},
          lineColor={255,0,0},
          fillColor={210,210,210},
          fillPattern=FillPattern.Solid,
          textString="stop",
          horizontalAlignment=TextAlignment.Left)}),             Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>
The simulation is terminated with message <code>text</code> when the Boolean input <code>u</code>
has a falling edge. With the default <code>delay = 0</code> this happens at the edge itself.
</p>

<p>
Some tools store only the state before the event at the instant a simulation is terminated, and
a verdict that a requirement block takes at that same edge is then missing from the result
(Modelon Impact does this). Setting <code>delay</code> (Advanced tab) to a small positive time,
one output interval say, terminates the simulation that much later, and the verdict is recorded.
Dymola and OpenModelica record the values at the edge and need no delay.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Parameter <code>delay</code> added: terminate a fixed time after the edge, for tools that do not record the edge's own values at termination (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2026-12-29T07:02:09Z",
      semanticHash = "49dbba9e7a138efd473503351b89d6a69e5e2d736405a0c7e7c6a9291a68eae4",
      effects = {
        __CMP_Effect(id = "logical-falling-edge-terminate.behaviour", provides = {"u"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logical-falling-edge-terminate.behaviour/definition",
            referent = "closed-form",
            statement = "The class behaves as documented: the run ends at the falling edge, or the stated delay after it. The verdict is false again from 0.3 s after the instant at which the run must end, so it is only true at the end of a run that was terminated in time",
            tolerance = "exact (Boolean passed of the test), checked in every establishing test",
            domain = "as run: delay = 0, 1",
            evidence = "report sec 3.7; 2 tests in Testing.LogicalBlocks.FallingEdgeTerminate")})}));
end FallingEdgeTerminate;
