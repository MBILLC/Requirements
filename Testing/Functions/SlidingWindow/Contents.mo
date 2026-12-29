within Testing.Functions.SlidingWindow;
model Contents "The contents of the buffer in a sequence worked out by hand"
  extends Modelica.Icons.Example;
  Integer nFail(start=-1, fixed=true) "Number of deviations; -1 before the call";
  Boolean passed = nFail == 0 "= true, if every value agreed";
equation
  when sample(0.5, 10) then
    nFail = Testing.Utilities.ringBufferDeviations(time);
  end when;
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>The contents of the buffer in a sequence worked out by hand.</p>
<p>MC/DC role: values that stay, values that leave, one exactly one window old, the empty buffer, and once around the ring</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"ring-buffer.contents/definition"}));
end Contents;
