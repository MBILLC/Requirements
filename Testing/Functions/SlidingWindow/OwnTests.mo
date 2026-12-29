within Testing.Functions.SlidingWindow;
model OwnTests "Calls the three test functions of the library"
  extends Modelica.Icons.Example;
  Boolean passed(start=false, fixed=true) "= true, once the test functions have returned";
equation
  when sample(0.5, 10) then
    passed = Testing.Utilities.runSlidingWindowTests(time);
  end when;
  annotation (experiment(StopTime=1, Tolerance=1e-8),
    Documentation(info="<html>
<p>Calls the three test functions of the library.</p>
<p>MC/DC role: maximum and accumulated duration, and the overflow of the buffer</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"ring-buffer.durations/definition"}));
end OwnTests;
