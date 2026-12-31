within Testing.Verify.Requirement;
model AtTheEnd "The verdict at the end of the run (terminal()), with properties that change exactly there"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.PropertySignal p_(
    t={0, 5},
    c={P.Satisfied, P.Violated}) "Violated at 5 s"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Testing.Utilities.PropertySignal q_(
    t={0, 5},
    c={P.Undecided, P.Satisfied}) "Decided at 5 s: Satisfied"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.Verify.Requirement lost(
    property=p_.y,
    text="lost") "Satisfied before 5 s"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Verify.Requirement met(
    property=q_.y,
    text="met") "Undecided before 5 s"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Requirements.Verify.Requirement brief(
    property=if at5 and not at5b then P.Violated else P.Satisfied,
    text="brief") "Violated at 5 s for one event iteration"
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_AtTheEnd_log.txt",
    htmlFile="Testing_Requirement_AtTheEnd_log.html") "Collects the verdicts at terminal()";
  Boolean passed = true "The check is the assert in the last event";
  Boolean at5(start=false, fixed=true) = time >= 5 "5 s reached";
  Boolean at5b(start=false, fixed=true) = pre(at5) "One event iteration later";
  Boolean at5c(start=false, fixed=true) = pre(at5b) "Two event iterations later";
equation
  when printViolations.closed then
    assert(Testing.Utilities.countLinesWith("Testing_Requirement_AtTheEnd_log.txt", "Violated,rig,AtTheEnd.lost,5,1,lost", time) == 1
      and Testing.Utilities.countLinesWith("Testing_Requirement_AtTheEnd_log.txt", "Satisfied,rig,AtTheEnd.met,1,met", time) == 1
      and Testing.Utilities.countLinesWith("Testing_Requirement_AtTheEnd_log.txt", "Satisfied,rig,AtTheEnd.brief,1,brief", time) == 1,
      "CheckPropertyAtEnd: a verdict at the end of the run is not the expected one");
    Modelica.Utilities.Streams.print("CheckPropertyAtEnd: as expected");
  end when;
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>The verdict at the end of the run (<code>terminal()</code>), with properties that change exactly there.</p>
<p>MC/DC role: pairs with <code>AtTheInstant</code> for <code>useEvaluationTime</code>. A tool without <code>terminal()</code> writes no verdict; the test then shows nothing</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-requirement.verdict/end-of-run"}));
end AtTheEnd;
