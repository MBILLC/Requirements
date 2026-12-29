within Testing.Verify.Requirement;
model BooleanRequirements "Boolean requirements: always true, and false for a while"
  extends Modelica.Icons.Example;
  Testing.Utilities.BooleanSignal b_(
    y0=true,
    t={3, 4}) "False from 3 s to 4 s"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.Verify.BooleanRequirement kept(
    u=true,
    text="kept") "Always true"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Verify.BooleanRequirement broken(
    u=b_.y,
    text="broken") "False once"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_BooleanRequirements_log.txt",
    htmlFile="Testing_Requirement_BooleanRequirements_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_BooleanRequirements_log.txt", "Satisfied,rig,BooleanRequirements.kept,1,kept", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BooleanRequirements_log.txt", "Violated,rig,BooleanRequirements.broken,3,1,broken", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BooleanRequirements_log.txt", ",", time) == 2 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 50) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>Boolean requirements: always true, and false for a while.</p>
<p>MC/DC role: both values of the input</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-boolean-requirement.verdict/log-line"}));
end BooleanRequirements;
