within Testing.Verify.Requirement;
model BriefValues "Values that last for one or two event iterations only"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Requirements.Verify.Requirement violated3b(
    property=if at3 and not at3b then P.Violated else P.Satisfied,
    text="violated3b") "Violated at 3 s for one iteration"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Verify.Requirement violated3c(
    property=if at3 and not at3c then P.Violated else P.Satisfied,
    text="violated3c") "Violated at 3 s for two iterations"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Requirements.Verify.Requirement violated5b(
    property=if at5 and not at5b then P.Violated else P.Satisfied,
    text="violated5b") "Violated at 5 s for one iteration"
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
  Requirements.Verify.Requirement violated5c(
    property=if at5 and not at5c then P.Violated else P.Satisfied,
    text="violated5c") "Violated at 5 s for two iterations"
    annotation (Placement(transformation(extent={{-20,-30},{0,-10}})));
  Requirements.Verify.Requirement decided3b(
    property=if at3 and not at3b then P.Satisfied else P.Undecided,
    text="decided3b") "Satisfied at 3 s for one iteration"
    annotation (Placement(transformation(extent={{-20,-60},{0,-40}})));
  Requirements.Verify.Requirement decided3c(
    property=if at3 and not at3c then P.Satisfied else P.Undecided,
    text="decided3c") "Satisfied at 3 s for two iterations"
    annotation (Placement(transformation(extent={{-20,-90},{0,-70}})));
  Requirements.Verify.Requirement decided5b(
    property=if at5 and not at5b then P.Satisfied else P.Undecided,
    text="decided5b") "Satisfied at 5 s for one iteration"
    annotation (Placement(transformation(extent={{-20,-120},{0,-100}})));
  Requirements.Verify.Requirement decided5c(
    property=if at5 and not at5c then P.Satisfied else P.Undecided,
    text="decided5c") "Satisfied at 5 s for two iterations"
    annotation (Placement(transformation(extent={{-20,-150},{0,-130}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_BriefValues_log.txt",
    htmlFile="Testing_Requirement_BriefValues_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
  Boolean at3(start=false, fixed=true) = time >= 3 "3 s reached";
  Boolean at3b(start=false, fixed=true) = pre(at3) "One event iteration later";
  Boolean at3c(start=false, fixed=true) = pre(at3b) "Two event iterations later";
  Boolean at5(start=false, fixed=true) = time >= 5 "5 s reached";
  Boolean at5b(start=false, fixed=true) = pre(at5) "One event iteration later";
  Boolean at5c(start=false, fixed=true) = pre(at5b) "Two event iterations later";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Satisfied,rig,BriefValues.violated3b,1,violated3b", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Satisfied,rig,BriefValues.violated3c,1,violated3c", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Satisfied,rig,BriefValues.violated5b,1,violated5b", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Satisfied,rig,BriefValues.violated5c,1,violated5c", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Untested,rig,BriefValues.decided3b,1,decided3b", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Untested,rig,BriefValues.decided3c,1,decided3c", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Untested,rig,BriefValues.decided5b,1,decided5b", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", "Untested,rig,BriefValues.decided5c,1,decided5c", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_BriefValues_log.txt", ",", time) == 8 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 75) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>Values that last for one or two event iterations only.</p>
<p>MC/DC role: pairs with <code>AtTheInstant</code> for the values that are taken back: the property has its old value again at the end of the same event, at 3 s and at the evaluation instant</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-requirement.verdict/settled-values"}));
end BriefValues;
