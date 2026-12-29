within Testing.Verify.Requirement;
model ViolatedLater "A violation after the evaluation instant does not count"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal p_(
    t={0, 5.5},
    c={P.Satisfied, P.Violated}) "Violated after 5 s"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.Verify.Requirement late(
    property=p_.y,
    text="late") "Satisfied at 5 s"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_ViolatedLater_log.txt",
    htmlFile="Testing_Requirement_ViolatedLater_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_ViolatedLater_log.txt", "Satisfied,rig,ViolatedLater.late,1,late", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_ViolatedLater_log.txt", ",", time) == 1 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 100) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>A violation after the evaluation instant does not count.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>time &lt; evaluationTime</code></p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-print-violations.satisfaction/share-satisfied",
      "verify-requirement.verdict/log-line"}));
end ViolatedLater;
