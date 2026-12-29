within Testing.Utilities;
impure function ringBufferDeviations "Counts the wrong contents of the sliding window buffer in a sequence worked out by hand"
  extends Modelica.Icons.Function;
  import SW = Requirements.Internal.SlidingWindow;
  input Real dummy "Any variable of the calling when-equation (keeps the call in it)";
  output Integer n "Number of deviations";
protected
  SW.Buffer b = SW.init(4, 0) "Window of 4 s that starts at 0";
algorithm
  // empty: no value; the next instant is two windows back
  n := (if SW.numberOfValues(b) == 0 then 0 else 1) + (if abs(SW.nextLeaving(b, 10) - 2) < 1e-9 then 0 else 1);
  // three values, all inside the window
  b := SW.push(b, 1, true);
  b := SW.push(b, 2, false);
  b := SW.push(b, 3, true);
  n := n + (if SW.numberOfValues(b) == 3 then 0 else 1) + (if SW.indexTime(b, 1) == 3 and SW.indexTime(b, 2) == 2 and SW.indexTime(b, 3) == 1 then 0 else 1)
     + (if SW.firstValue(b) and SW.lastValue(b) and not SW.indexValue(b, 2) then 0 else 1) + (if abs(SW.nextLeaving(b, 3) - 5) < 1e-9 then 0 else 1);
  // at 6.5 the values of 1 and 2 have left
  b := SW.push(b, 6.5, false);
  n := n + (if SW.numberOfValues(b) == 2 then 0 else 1) + (if SW.indexTime(b, 2) == 3 then 0 else 1) + (if not SW.firstValue(b) and SW.lastValue(b) then 0 else 1)
     + (if abs(SW.nextLeaving(b, 6.5) - 7) < 1e-9 then 0 else 1);
  // at 7 the value of 3 is exactly one window old: it leaves
  b := SW.removeOldest(b, 7);
  n := n + (if SW.numberOfValues(b) == 1 then 0 else 1) + (if SW.indexTime(b, 1) == 6.5 then 0 else 1);
  // at 10.5 the last value leaves: empty again
  b := SW.removeOldest(b, 10.5);
  n := n + (if SW.numberOfValues(b) == 0 then 0 else 1) + (if abs(SW.nextLeaving(b, 10.5) - 2.5) < 1e-9 then 0 else 1);
  // 25 values every 0.5 s run once around the ring of 20 elements; the last 8 are inside the window
  for i in 1:25 loop
    b := SW.push(b, 100 + 0.5*i, mod(i, 2) == 0);
  end for;
  n := n + (if SW.numberOfValues(b) == 8 then 0 else 1) + (if SW.indexTime(b, 1) == 112.5 and SW.indexTime(b, 8) == 109 then 0 else 1)
     + (if not SW.firstValue(b) and SW.lastValue(b) and SW.indexValue(b, 2) then 0 else 1);
  b := SW.removeOldest(b, 111);
  n := n + (if SW.numberOfValues(b) == 8 then 0 else 1);
  b := SW.removeOldest(b, 115);
  n := n + (if SW.numberOfValues(b) == 3 then 0 else 1) + (if SW.indexTime(b, 3) == 111.5 then 0 else 1);
  annotation (Documentation(info="<html>
<p>Pushes and removes values of a window of 4 s and compares count, instants, values and the next instant at which a value
leaves with the ones worked out by hand. The result does not depend on the durations, which the library's own test
functions check: a buffer that never drops a value would still give the right durations.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end ringBufferDeviations;
