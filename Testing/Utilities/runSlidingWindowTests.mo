within Testing.Utilities;
impure function runSlidingWindowTests "Calls the library's own tests of the sliding window buffer"
  extends Modelica.Icons.Function;
  input Real dummy "Any variable of the calling when-equation (keeps the call in it)";
  output Boolean ok "= true, when every test function has returned";
algorithm
  Requirements.Internal.TestSlidingWindow.testMaxDuration();
  Requirements.Internal.TestSlidingWindow.testAccumulatedDuration();
  Requirements.Internal.TestSlidingWindow.testFullBuffer();
  ok := true;
  annotation (Documentation(info="<html>
<p>Each test function stops the run with an error when a value is wrong.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end runSlidingWindowTests;
