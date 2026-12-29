within Testing.Functions.Units;
model Phasors "Polar and rectangular form of phasors"
  extends Modelica.Icons.Example;
  Integer nFail = (if abs(Requirements.Units.Phasors.magnitude(-3, 4) - (5)) <= 1e-9*max(1, abs(5)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.phaseAngle(-1, 1) - (0.75*Modelica.Constants.pi)) <= 1e-9*max(1, abs(0.75*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.phaseAngle(-1, -1) - (-0.75*Modelica.Constants.pi)) <= 1e-9*max(1, abs(-0.75*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.phaseAngle(1, -1) - (-0.25*Modelica.Constants.pi)) <= 1e-9*max(1, abs(-0.25*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.realPart(2, Modelica.Constants.pi/3) - (1)) <= 1e-9*max(1, abs(1)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.imaginaryPart(2, Modelica.Constants.pi/6) - (1)) <= 1e-9*max(1, abs(1)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.wrapAngle(3.5*Modelica.Constants.pi) - (-0.5*Modelica.Constants.pi)) <= 1e-9*max(1, abs(-0.5*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.wrapAngle(-2.5*Modelica.Constants.pi) - (-0.5*Modelica.Constants.pi)) <= 1e-9*max(1, abs(-0.5*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.wrapAngle(0.5*Modelica.Constants.pi) - (0.5*Modelica.Constants.pi)) <= 1e-9*max(1, abs(0.5*Modelica.Constants.pi)) then 0 else 1)
    + (if abs(Requirements.Units.Phasors.phaseDifference(0.9*Modelica.Constants.pi, -0.9*Modelica.Constants.pi) - (-0.2*Modelica.Constants.pi)) <= 1e-9*max(1, abs(-0.2*Modelica.Constants.pi)) then 0 else 1) "Number of deviations";
  Boolean passed = nFail == 0 "= true, if every value agreed";
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Polar and rectangular form of phasors.</p>
<p>MC/DC role: every quadrant, and the wrapping on both sides</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"phasors.polar-form/definition"}));
end Phasors;
