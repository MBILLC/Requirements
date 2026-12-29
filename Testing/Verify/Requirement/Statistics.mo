within Testing.Verify.Requirement;
model Statistics "The statistics are logged beside the verdict"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal p_(
    t={0, 1, 3},
    c={P.Satisfied, P.Violated, P.Satisfied}) "Violated from 1 s to 3 s"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.Verify.Requirement logged(
    property=p_.y,
    text="logged",
    computeStatistics=true,
    useMargin=true,
    margin=if time < 1 then 1 elseif time < 3 then -0.5 else 1) "With statistics"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_Statistics_log.txt",
    htmlFile="Testing_Requirement_Statistics_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_Statistics_log.txt", "Violated,rig,Statistics.logged,1,1,logged", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_Statistics_log.txt", "Statistics,rig,Statistics.logged,1,2,0.4,2,1,-0.5,1,0,0", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_Statistics_log.txt", ",", time) == 2 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 0) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The statistics are logged beside the verdict.</p>
<p>MC/DC role: pairs with <code>Base</code> for <code>computeStatistics</code> and <code>useMargin</code>: one violation of 2 s in 5 s of applicable time, a fraction of 0.4</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-requirement.statistics/log-line"}));
end Statistics;
