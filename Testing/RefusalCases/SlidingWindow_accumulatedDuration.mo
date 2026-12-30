within Testing.RefusalCases;
model SlidingWindow_accumulatedDuration "Must be refused by Requirements.Internal.SlidingWindow"
  impure function f
    input Real t;
    output Real y;
  protected
    Requirements.Internal.SlidingWindow.Buffer b;
    Boolean v;
  algorithm
    b := Requirements.Internal.SlidingWindow.init(10, 0);
    b := Requirements.Internal.SlidingWindow.push(b, 1, true);
    b := Requirements.Internal.SlidingWindow.push(b, 2, true);
    b := Requirements.Internal.SlidingWindow.push(b, 3, true);
    b := Requirements.Internal.SlidingWindow.push(b, 4, false);
    y := Requirements.Internal.SlidingWindow.accumulatedDuration(b, 5, false);
  end f;
  discrete Real y(start=0, fixed=true) "Result";
equation
  when sample(0.5, 10) then
    y = f(time);
  end when;
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.Internal.SlidingWindow</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end SlidingWindow_accumulatedDuration;
