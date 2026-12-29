within Testing.Verify.Requirement;
model Base "Four requirements with the four verdicts"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal p_(
    t={0, 1, 2, 3, 4},
    c={P.Undefined, P.Satisfied, P.Violated, P.Undefined, P.Satisfied}) "Violated at 2 s, two attempts"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.PropertySignal q_(
    t={0, 1, 2},
    c={P.Undefined, P.Undecided, P.Satisfied}) "Satisfied from 2 s on"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.Verify.Requirement violated(
    property=p_.y,
    text="first") "Violated once, then satisfied"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Verify.Requirement undecided(
    property=P.Undecided,
    text="second") "Never decided"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Requirements.Verify.Requirement undefined(
    property=P.Undefined,
    text="third") "Never applicable"
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
  Requirements.Verify.Requirement satisfied(
    property=q_.y,
    text="fourth") "Satisfied"
    annotation (Placement(transformation(extent={{-20,-30},{0,-10}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_Base_log.txt",
    htmlFile="Testing_Requirement_Base_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_Base_log.txt", "Violated,rig,Base.violated,2,2,first", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_Base_log.txt", "Untested,rig,Base.undecided,1,second", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_Base_log.txt", "Untested,rig,Base.undefined,0,third", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_Base_log.txt", "Satisfied,rig,Base.satisfied,1,fourth", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_Base_log.txt", ",", time) == 4 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 50) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>Four requirements with the four verdicts.</p>
<p>MC/DC role: Violated, Undecided and Undefined (both untested), Satisfied</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-print-violations.satisfaction/share-satisfied",
      "verify-requirement.verdict/log-line"}));
end Base;
