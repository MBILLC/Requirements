within Testing.Verify.Requirement;
model AtTheInstant "The property changes exactly at the evaluation instant"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal p_(
    t={0, 5},
    c={P.Satisfied, P.Violated}) "Violated from 5 s on"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.PropertySignal q_(
    t={0, 5},
    c={P.Undecided, P.Violated}) "Decided at 5 s: Violated"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Testing.Utilities.PropertySignal r_(
    t={0, 5},
    c={P.Undecided, P.Satisfied}) "Decided at 5 s: Satisfied"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Testing.Utilities.PropertySignal v_(
    t={0, 5},
    c={P.Satisfied, P.Undefined}) "No longer applicable at 5 s"
    annotation (Placement(transformation(extent={{-80,-30},{-60,-10}})));
  Requirements.Verify.Requirement lost(
    property=p_.y,
    text="lost") "Satisfied before 5 s"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Verify.Requirement missed(
    property=q_.y,
    text="missed") "Undecided before 5 s"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Requirements.Verify.Requirement met(
    property=r_.y,
    text="met") "Undecided before 5 s"
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
  Requirements.Verify.Requirement over(
    property=v_.y,
    text="over") "Satisfied before 5 s"
    annotation (Placement(transformation(extent={{-20,-30},{0,-10}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_AtTheInstant_log.txt",
    htmlFile="Testing_Requirement_AtTheInstant_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_AtTheInstant_log.txt", "Violated,rig,AtTheInstant.lost,5,1,lost", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_AtTheInstant_log.txt", "Violated,rig,AtTheInstant.missed,5,1,missed", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_AtTheInstant_log.txt", "Satisfied,rig,AtTheInstant.met,1,met", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_AtTheInstant_log.txt", "Satisfied,rig,AtTheInstant.over,1,over", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_AtTheInstant_log.txt", ",", time) == 4 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 50) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The property changes exactly at the evaluation instant.</p>
<p>MC/DC role: pairs with <code>ViolatedLater</code>: the value that the property takes at the evaluation instant counts</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-requirement.verdict/last-instant"}));
end AtTheInstant;
