within Testing.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion;
model Base "A distortion of 20 % against a limit of 30 %"
  extends Modelica.Icons.Example;
  import P = Requirements.Types.Property;
  Testing.Utilities.BooleanSignal condition_(
    y0=false,
    t={1, 1.5, 3, 3.5}) "Stimulus of condition"
    annotation (Placement(transformation(extent={{-80,60},{-60,80}})));
  Requirements.ChecksInFixedWindow_withFFT.MaxTotalHarmonicDistortion dut(
    condition=condition_.y,
    u=0.3 + (if time < 2.5 then 1 else 2)*sin(4*Modelica.Constants.pi*time) + 0.2*sin(12*Modelica.Constants.pi*time),
    f_resolution=1,
    storeFFTonFile=false,
    scale=1,
    f_base=2,
    n_harmonics=4,
    THDmax=0.3) "Block under test"
    annotation (Placement(transformation(extent={{-20,60},{0,80}})));
  Testing.Utilities.CheckProperty yCheck(
    actual=dut.y,
    t={0, 1, 2},
    expected={P.Undefined, P.Undecided, P.Satisfied}) "The verdict against its definition"
    annotation (Placement(transformation(extent={{40,60},{60,80}})));
  Testing.Utilities.CheckReal marginCheck(
    actual=dut.margin,
    y0={0.1},
    tol=1e-6,
    active=time > 2 and time < 3) "Closed form of margin"
    annotation (Placement(transformation(extent={{40,30},{60,50}})));
  Boolean passed = yCheck.passed and marginCheck.passed "= true, if every check of this test passed";
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>A distortion of 20 % against a limit of 30 %.</p>
<p>MC/DC role: Satisfied</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"spectrum-functions.through-the-blocks/definition",
      "spectrum-max-total-harmonic-distortion.margin/definition",
      "spectrum-max-total-harmonic-distortion.verdict/definition"}));
end Base;
