within Testing.Verify.Requirement;
model SpectrumAtTheInstant "The last spectrum is computed at the evaluation instant, from a buffer that is half full"
  extends Modelica.Icons.Example;
  Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain twice(
    condition=time >= 1 and time < 1.5 or time >= 4.47,
    u=(if time < 2.5 then 0.1 else 5)*sin(4*Modelica.Constants.pi*time),
    f_resolution=1,
    f_max=10,
    storeFFTonFile=false,
    maxAmplitude=[0, 0.5; 10, 0.5]) "Satisfied at 2 s, violated at 5 s"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain once(
    condition=time >= 4.47,
    u=(if time < 2.5 then 0.1 else 5)*sin(4*Modelica.Constants.pi*time),
    f_resolution=1,
    f_max=10,
    storeFFTonFile=false,
    maxAmplitude=[0, 0.5; 10, 0.5]) "Violated at 5 s"
    annotation (Placement(transformation(extent={{-80,30},{-60,50}})));
  Requirements.ChecksInFixedWindow_withFFT.WithinAbsoluteDomain open(
    condition=time >= 4.47,
    u=(if time < 2.5 then 0.1 else 5)*sin(4*Modelica.Constants.pi*time),
    f_resolution=1,
    f_max=10,
    storeFFTonFile=false,
    maxAmplitude=[0, 50; 10, 50]) "Below the limit at 5 s, but the buffer is not full: Undecided"
    annotation (Placement(transformation(extent={{-80,0},{-60,20}})));
  Requirements.Verify.Requirement lost(
    property=twice.y,
    text="lost") "Satisfied, then violated"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Requirements.Verify.Requirement missed(
    property=once.y,
    text="missed") "Violated"
    annotation (Placement(transformation(extent={{-20,30},{0,50}})));
  Requirements.Verify.Requirement unknown(
    property=open.y,
    text="unknown") "Never decided"
    annotation (Placement(transformation(extent={{-20,0},{0,20}})));
  inner Requirements.Interfaces.ObservationID observationID(name="rig") "Name of the observed instance";
  inner Requirements.Verify.PrintViolations printViolations(
    logFile="Testing_Requirement_SpectrumAtTheInstant_log.txt",
    htmlFile="Testing_Requirement_SpectrumAtTheInstant_log.html",
    useEvaluationTime=true,
    evaluationTime=5) "Collects the verdicts";
  Integer nFail(start=0, fixed=true) "Number of missing or wrong log lines";
  Boolean passed(start=false, fixed=true) "= true, if the log file and the satisfaction are as documented";
equation
  when time >= 6 then
    nFail = (if Testing.Utilities.countLinesWith("Testing_Requirement_SpectrumAtTheInstant_log.txt", "Violated,rig,SpectrumAtTheInstant.lost,5,1,lost", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_SpectrumAtTheInstant_log.txt", "Violated,rig,SpectrumAtTheInstant.missed,5,1,missed", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_SpectrumAtTheInstant_log.txt", "Untested,rig,SpectrumAtTheInstant.unknown,1,unknown", time) == 1 then 0 else 1)
      + (if Testing.Utilities.countLinesWith("Testing_Requirement_SpectrumAtTheInstant_log.txt", ",", time) == 3 then 0 else 1);
    passed = nFail == 0 and abs(printViolations.satisfaction - 1/6*100) < 1e-6;
  end when;
  annotation (experiment(StopTime=7, Tolerance=1e-8),
    Documentation(info="<html>
<p>The last spectrum is computed at the evaluation instant, from a buffer that is half full.</p>
<p>MC/DC role: pairs with <code>Base</code> for a check block that decides at the evaluation instant only</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"log-functions.lines/definition",
      "verify-requirement.verdict/last-instant"}));
end SpectrumAtTheInstant;
