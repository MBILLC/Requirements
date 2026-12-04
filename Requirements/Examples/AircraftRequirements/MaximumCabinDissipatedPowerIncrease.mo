within Requirements.Examples.AircraftRequirements;
model MaximumCabinDissipatedPowerIncrease
  "Requirement: The dissipated power of cabin area is limited to ensure passenger comfort"
   extends Modelica.Icons.Example;
   import Requirements.LogicalFunctions.*;

  parameter Real P_RoClim= 2/100 "Maximum relative increase of the cabin dissipated power per hour (maxIncrease1.upperPercentageLimit = 100*P_RoClim)";

  inner Requirements.Verify.PrintViolations printViolations(evaluationTime=14400)
    "Prints the requirement verdicts and writes the log files at the end of the simulation"
    annotation (Placement(transformation(extent={{-80,20},{-60,40}})));
  Verify.BooleanRequirement Requirement_CabinDissipatedPower(text="In the cabin area the dissipated
power should not increase 
more than 2% per hour
(to ensure passenger comfort).")
    "Requirement: the cabin dissipated power increases by at most 2 % per hour"
    annotation (Placement(transformation(extent={{0,20},{60,40}})));
  ChecksInSlidingWindow.MaxPercentageIncrease maxIncrease1(window(displayUnit="h")=
         3600, upperPercentageLimit=100*P_RoClim)
    "Checks that the percentage increase within a 1 h sliding window stays below 100*P_RoClim % (2 %)"
    annotation (Placement(transformation(extent={{-40,20},{-20,40}})));
  Modelica.Blocks.Sources.CombiTimeTable P_cabin(table=[0,20; 3600,20; 7200,
        20.4; 10000,21.4; 13000,21])
    "Test trajectory of the dissipated power in the cabin area"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
equation
  connect(P_cabin.y[1], maxIncrease1.u) annotation (Line(points={{-59,70},{-48,70},
          {-48,30},{-42,30}}, color={0,0,127}));
  connect(maxIncrease1.y, Requirement_CabinDissipatedPower.u)
    annotation (Line(points={{-19,30},{-2,30}}, color={255,0,255}));
  annotation (Documentation(info="<html>
<p>
This example demonstrates the modeling and verification of the 
following aircraft requirement:
</p>

<blockquote><p>
<b>Requirement</b>:<br>
In the cabin area the dissipated power should not increase more 
than 2% per hour (to ensure passenger comfort).
</p></blockquote>

<p>
This requirement can be modelled with the 
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxPercentageIncrease\">ChecksInSlidingWindow.MaxPercentageIncrease</a>
block with a window of 1 h and <code>upperPercentageLimit = 100*P_RoClim</code>
(parameter <code>P_RoClim</code> = 2/100, the maximum relative increase per hour).
</p>

<p>
Setup of this example:
</p>

<p><blockquote>
<img src=\"modelica://Requirements/Resources/Images/Examples/AircraftRequirements/MaximumCabinDissipatedPowerIncrease1.png\">
</blockquote></p>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/AircraftRequirements/MaximumCabinDissipatedPowerIncrease2.png\"></td>
    </tr>

<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Dec. 3, 2026 </td>
    <td valign=\"top\"> <code>maxIncrease1.upperPercentageLimit</code> is bound to <code>100*P_RoClim</code> instead of the literal 2, so that the parameter <code>P_RoClim</code> sets the limit of the requirement (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"),
         Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={      Text(
          extent={{-94,92},{-2,88}},
          lineColor={0,140,72},
          fontSize=10,
          horizontalAlignment=TextAlignment.Left,
          textStyle={TextStyle.Bold},
          textString="Aircraft status to be verified"),Text(
          extent={{-94,51},{-2,47}},
          lineColor={0,140,72},
          fontSize=10,
          horizontalAlignment=TextAlignment.Left,
          textString="Requirements definition",
          textStyle={TextStyle.Bold})}),
    experiment(StopTime=14400),
    __Dymola_experimentSetupOutput);
end MaximumCabinDissipatedPowerIncrease;
