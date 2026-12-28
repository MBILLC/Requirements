within Requirements.Internal;
package TestSlidingWindow "Test functions of package SlidingWindow (assert the durations of hand-computed cases)"
   extends Modelica.Icons.Package;

  impure function testMaxDuration "Test SlidingWindow.maxDuration on seven cases with known results"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Streams.print;

  protected
     SlidingWindow.Buffer buffer "Sliding window buffer of the current case";
    SI.Time duration "Duration computed by the function under test";
     constant Real eps = 1e-10 "Tolerance of the comparison with the expected duration";
  algorithm
     buffer :=SlidingWindow.init(4, 0);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     buffer :=SlidingWindow.push(buffer, 2.1, false);
     buffer :=SlidingWindow.push(buffer, 3.2, true);
     buffer :=SlidingWindow.push(buffer, 4.5, false);
     buffer :=SlidingWindow.push(buffer, 5.3, true);
     buffer :=SlidingWindow.push(buffer, 6.4, false);
     buffer :=SlidingWindow.removeOldest(buffer, 6.5);
     duration :=SlidingWindow.maxDuration(buffer, 6.7);
     print("1: duration = " + String(duration) + " (should be 1.3 s)");
     assert( abs(duration - 1.3)<=eps, "1: Wrong duration");

     buffer :=SlidingWindow.init(4, 0);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     buffer :=SlidingWindow.push(buffer, 3.2, false);
     buffer :=SlidingWindow.push(buffer, 4.5, true);
     buffer :=SlidingWindow.push(buffer, 5.3, false);
     buffer :=SlidingWindow.push(buffer, 5.5, true);
     buffer :=SlidingWindow.removeOldest(buffer, 5.6);

     duration :=SlidingWindow.maxDuration(buffer, 5.7);
     print("2: duration = " + String(duration) + " (should be 1.5 s)");
     assert( abs(duration - 1.5)<=eps, "2: Wrong duration");

     duration :=SlidingWindow.maxDuration(buffer, 9.7);
     print("3: duration = " + String(duration) + " (should be 4 s)");
     assert( abs(duration - 4)<=eps, "3: Wrong duration");

     buffer :=SlidingWindow.init(2, 0);
     buffer :=SlidingWindow.push(buffer, 0.0, false);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     duration :=SlidingWindow.maxDuration(buffer, 1.0, true);
     print("4: duration = " + String(duration) + " (should be 0 s)");
     assert( abs(duration)<=eps, "4: Wrong duration");

     buffer :=SlidingWindow.init(2, 0);
     buffer :=SlidingWindow.push(buffer, 0.0, false);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     buffer :=SlidingWindow.push(buffer, 3.0, false);
     buffer :=SlidingWindow.removeOldest(buffer, 4.0);

     duration :=SlidingWindow.maxDuration(buffer, 4.0, false);
     print("5: duration = " + String(duration) + " (should be 1 s)");
     assert( abs(duration - 1.0)<=eps, "5: Wrong duration");

     duration :=SlidingWindow.maxDuration(buffer, 4.1, false);
     print("6: duration = " + String(duration) + " (should be 0.9 s)");
     assert( abs(duration - 0.9)<=eps, "6: Wrong duration");

     buffer :=SlidingWindow.init(2, 0);
     buffer :=SlidingWindow.push(buffer, 0.0, false);
     buffer :=SlidingWindow.push(buffer, 1.0, true);

     duration :=SlidingWindow.maxDuration(buffer, 2.5, true);
     print("7: duration = " + String(duration) + " (should be 1.5 s)");
     assert( abs(duration - 1.5)<=eps, "7: Wrong duration");
  annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Tests <a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">SlidingWindow.maxDuration</a>,
the function the MinDuration check uses. Seven cases are built with
<a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>, with window lengths of
4 s and 2 s: several true phases in the window, a running true phase, a window longer than every phase
(the result is clipped to <code>T</code>), a change at the current instant, and the oldest element leaving the
window. For each case the computed duration is printed with the expected value and asserted to be within
<code>eps = 1e-10</code> of it; a failing case stops with the message \"&lt;case&gt;: Wrong duration\".
</p>
<p>
The function has no inputs or outputs; call it from the command line or a script of the tool, e.g.
<code>Requirements.Internal.TestSlidingWindow.testMaxDuration()</code>. The function is impure because
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and print are.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: renamed from testMinDuration (it tests maxDuration) and declared impure.</p>
</html>"));
  end testMaxDuration;

  impure function testAccumulatedDuration "Test SlidingWindow.accumulatedDuration on seven cases with known results"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Streams.print;

  protected
     SlidingWindow.Buffer buffer "Sliding window buffer of the current case";
    SI.Time duration "Duration computed by the function under test";
     constant Real eps = 1e-10 "Tolerance of the comparison with the expected duration";
  algorithm
     buffer :=SlidingWindow.init(4, 0);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     buffer :=SlidingWindow.push(buffer, 2.1, false);
     buffer :=SlidingWindow.push(buffer, 3.2, true);
     buffer :=SlidingWindow.push(buffer, 4.5, false);
     buffer :=SlidingWindow.push(buffer, 5.3, true);
     buffer :=SlidingWindow.push(buffer, 6.4, false);
     buffer :=SlidingWindow.removeOldest(buffer, 6.5);

     // 6.4-5.3 + 4.5-3.2
     duration :=SlidingWindow.accumulatedDuration(buffer, 6.7);
     print("1: duration = " + String(duration) + " (should be 2.4 s)");
     assert( abs(duration - 2.4)<=eps, "1: Wrong duration");

     buffer :=SlidingWindow.init(4, 0);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     buffer :=SlidingWindow.push(buffer, 3.2, false);
     buffer :=SlidingWindow.push(buffer, 4.5, true);
     buffer :=SlidingWindow.push(buffer, 5.3, false);
     buffer :=SlidingWindow.push(buffer, 5.5, true);
     buffer :=SlidingWindow.removeOldest(buffer, 5.6);

     // 5.7-5.5 + 5.3-4.5 + 3.2-1.7
     duration :=SlidingWindow.accumulatedDuration(buffer, 5.7);
     print("2: duration = " + String(duration) + " (should be 2.5 s)");
     assert( abs(duration - 2.5)<=eps, "2: Wrong duration");

     duration :=SlidingWindow.accumulatedDuration(buffer, 9.7);
     print("3: duration = " + String(duration) + " (should be 4 s)");
     assert( abs(duration - 4)<=eps, "3: Wrong duration");

     buffer :=SlidingWindow.init(2, 0);
     buffer :=SlidingWindow.push(buffer, 0.0, false);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     duration :=SlidingWindow.accumulatedDuration(buffer, 1.0, true);
     print("4: duration = " + String(duration) + " (should be 0 s)");
     assert( abs(duration)<=eps, "4: Wrong duration");

     buffer :=SlidingWindow.init(2, 0);
     buffer :=SlidingWindow.push(buffer, 0.0, false);
     buffer :=SlidingWindow.push(buffer, 1.0, true);
     buffer :=SlidingWindow.push(buffer, 3.0, false);
     buffer :=SlidingWindow.removeOldest(buffer, 4.0);

     duration :=SlidingWindow.accumulatedDuration(buffer, 4.0, false);
     print("5: duration = " + String(duration) + " (should be 1 s)");
     assert( abs(duration - 1.0)<=eps, "5: Wrong duration");

     duration :=SlidingWindow.accumulatedDuration(buffer, 4.1, false);
     print("6: duration = " + String(duration) + " (should be 0.9 s)");
     assert( abs(duration - 0.9)<=eps, "6: Wrong duration");

     buffer :=SlidingWindow.init(2, 0);
     buffer :=SlidingWindow.push(buffer, 0.0, false);
     buffer :=SlidingWindow.push(buffer, 1.0, true);

     duration :=SlidingWindow.accumulatedDuration(buffer, 2.5, true);
     print("7: duration = " + String(duration) + " (should be 1.5 s)");
     assert( abs(duration - 1.5)<=eps, "7: Wrong duration");
  annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Tests <a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">SlidingWindow.accumulatedDuration</a>
on the same seven buffers as <a href=\"modelica://Requirements.Internal.TestSlidingWindow.testMaxDuration\">testMaxDuration</a>,
built with <a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>; the expected values are
the sums of the true phases in the window (e.g. 6.4 - 5.3 + 4.5 - 3.2 = 2.4 s in the first case). For each case
the computed duration is printed with the expected value and asserted to be within <code>eps = 1e-10</code> of it;
a failing case stops with the message \"&lt;case&gt;: Wrong duration\".
</p>
<p>
The function has no inputs or outputs; call it from the command line or a script of the tool, e.g.
<code>Requirements.Internal.TestSlidingWindow.testAccumulatedDuration()</code>. The function is impure because
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and print are.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: declared impure.</p>
</html>"));
  end testAccumulatedDuration;

  impure function testFullBuffer "Test SlidingWindow.push on a buffer that overflows"
     extends Modelica.Icons.Function;
     import Modelica.Utilities.Streams.print;

  protected
     constant Integer nBuffer = SlidingWindow.nBuffer "Length of the buffer";
     SlidingWindow.Buffer buffer "Sliding window buffer";
    SI.Time duration "Duration computed by maxDuration";
     constant Real eps = 1e-10 "Tolerance of the comparison with the expected duration";
  algorithm
     // nBuffer + 5 alternating changes at t = 1, 2, ..., all within a window of 100 s
     buffer :=SlidingWindow.init(100, 0);
     for k in 1:nBuffer + 5 loop
        buffer :=SlidingWindow.push(buffer, k, mod(k, 2) == 1);
     end for;
     print("nElem = " + String(SlidingWindow.numberOfValues(buffer)) + " (should be " + String(nBuffer) + ")");
     assert(SlidingWindow.numberOfValues(buffer) == nBuffer, "Full buffer: wrong number of elements");
     assert(SlidingWindow.indexTime(buffer, 1) == nBuffer + 5, "Full buffer: wrong newest element");
     assert(SlidingWindow.indexTime(buffer, nBuffer) == 6, "Full buffer: wrong oldest element");
     duration :=SlidingWindow.maxDuration(buffer, nBuffer + 5.5, true);
     print("duration = " + String(duration) + " (should be 1 s)");
     assert(abs(duration - 1)<=eps, "Full buffer: wrong duration");
  annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Tests <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">SlidingWindow.push</a> on a buffer that
overflows: nBuffer + 5 alternating changes at t = 1, 2, ... s are pushed in a window of 100 s. The buffer must
then hold nBuffer elements, the newest at t = nBuffer + 5 s and the oldest at t = 6 s, and
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> must give 1 s. The
warning \"buffer of sliding window too small\" is printed five times. The function has no inputs or outputs; call
it with <code>Requirements.Internal.TestSlidingWindow.testFullBuffer()</code>.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: added.</p>
</html>"));
  end testFullBuffer;
  annotation (Documentation(info="<html>
<p>
Test functions of the sliding-window buffer <a href=\"modelica://Requirements.Internal.SlidingWindow\">SlidingWindow</a>:
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testMaxDuration\">testMaxDuration</a> tests
<code>maxDuration</code> and <a href=\"modelica://Requirements.Internal.TestSlidingWindow.testAccumulatedDuration\">testAccumulatedDuration</a>
tests <code>accumulatedDuration</code>, each on seven buffers whose durations are computed by hand, and
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testFullBuffer\">testFullBuffer</a> tests
<code>push</code> on a buffer that overflows. Each function prints the computed and the expected values and stops
with an assertion at the first wrong one.
They are not models and are not run by the examples of the library; call them from the command line or a script of
the tool after a change to SlidingWindow.
</p>
</html>"));
end TestSlidingWindow;
