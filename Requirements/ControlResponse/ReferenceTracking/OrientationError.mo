within Requirements.ControlResponse.ReferenceTracking;
block OrientationError "Angle between two frames, from their rotation matrices"
  Modelica.Blocks.Interfaces.RealInput T[3, 3] "Rotation matrix of the frame"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));
  Modelica.Blocks.Interfaces.RealInput TRef[3, 3] "Rotation matrix of the reference frame, in the same convention"
    annotation (Placement(transformation(extent={{-140,-80},{-100,-40}})));
  Modelica.Blocks.Interfaces.RealOutput angle(unit="rad", displayUnit="deg") = noEvent(2*asin(min(1, sqrt(sum((T[i, j] - TRef[i, j])^2 for i in 1:3, j in 1:3))/(2*sqrt(2)))))
    "Angle of the one rotation that takes the reference frame to the frame, 0 .. pi"
    annotation (Placement(transformation(extent={{100,-10},{120,10}})));
protected
  constant Real tolerance = 1e-4 "Largest deviation of T*transpose(T) from the identity";
  function isRotation "= true, if a matrix is orthogonal and right-handed"
    extends Modelica.Icons.Function;
    input Real T[3, 3] "Matrix";
    input Real tolerance "Largest deviation of an element of T*transpose(T) from the identity";
    output Boolean result "= true, if T is a rotation matrix";
  protected
    Real scalarProduct "Scalar product of two rows";
  algorithm
    result := T[3, :]*cross(T[1, :], T[2, :]) > 0;
    for i in 1:3 loop
      for j in 1:3 loop
        scalarProduct := T[i, :]*T[j, :];
        result := result and abs(scalarProduct - (if i == j then 1 else 0)) <= tolerance;
      end for;
    end for;
  end isRotation;
equation
  assert(noEvent(isRotation(T, tolerance)), "OrientationError: T is not a rotation matrix");
  assert(noEvent(isRotation(TRef, tolerance)), "OrientationError: TRef is not a rotation matrix");
  annotation (defaultComponentName="orientationError1",
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}), graphics={
        Rectangle(extent={{-100,100},{100,-100}}, lineColor={0,0,0}, lineThickness=5.0, fillColor={210,210,210},
          fillPattern=FillPattern.Solid, borderPattern=BorderPattern.Raised),
        Line(points={{-40,70},{-40,-40},{70,-40}}, color={0,140,72}, pattern=LinePattern.Dash),
        Line(points={{-68,66},{-40,-40},{66,-12}}, color={0,0,255}, thickness=0.5),
        Text(extent={{-100,-70},{100,-100}}, textColor={0,0,0}, textString="orientation error")}),
    Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
angle = <b>OrientationError</b>(T=frame_b.R.T, TRef=reference.frame_b.R.T).angle;
</p></blockquote>

<h4>Description</h4>
<p>
The angle of the one rotation that takes the reference frame to the frame, about whatever axis:
<code>2*asin(|T - TRef|/(2*&radic;2))</code>, with the root of the sum of the squares of all elements as |.|. It lies between 0 and
&pi; and is accurate for small angles, where the usual formula with the arc cosine of the trace loses all digits.
</p>
<p>
It does not matter whether the matrices take vectors from the world to the frame, as <code>R.T</code> in Modelica.Mechanics.MultiBody
does, or back, as long as both do the same.
</p>
<p>
A matrix that is not a rotation stops the simulation: its rows must be orthogonal and of length 1 to 1e-4, and right-handed.
</p>
<h4>Limitation</h4>
<p>
Close to &pi; the angle is only known to about 1e-8 rad, and the axis of the rotation is not given.
</p>
<h4>Example</h4>
<p>
<a href=\"modelica://Requirements.Examples.Elementary.ReferenceTracking.RobotTool\">Examples.Elementary.ReferenceTracking.RobotTool</a>.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
__CMP_Evidence(schema = "0.1", updated = "2027-01-02T13:08:24Z",
      semanticHash = "f82e600faa14b9f2af9a7c3dc96f076dc584c2ac358cac2a5080f729226377b0",
      effects = {
        __CMP_Effect(id = "control-orientation-error.angle", provides = {"angle"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "control-orientation-error.angle/definition",
            referent = "closed-form",
            statement = "The output angle equals the value computed outside the library from the definition, at every check instant. Definition: a rotation matrix written out with Rodrigues' formula for the axis {1, 2, 2}/3; the error is the angle that was put in",
            tolerance = "1e-12 absolute; 1e-14 absolute; 1e-7 absolute, checked in every establishing test",
            domain = "as run: the stimuli of the establishing tests",
            evidence = "report sec 3.5; 5 tests in Testing.ControlResponse.OrientationError")})},
      limitations = {"close to pi the angle is known to about 1e-8 rad only"}));
end OrientationError;
