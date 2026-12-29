within Requirements.Internal;
package SlidingWindow "Ring buffer of the Boolean value changes in a sliding time window, and the functions operating on it (used by ChecksInSlidingWindow)"
   extends Modelica.Icons.Package;
   constant Integer nBuffer = 20 "Length of buffer";
   record Buffer "Memory of sliding window"
    extends Modelica.Icons.Record;
    SI.Time T "Length of sliding window";
    SI.Time t0 "Time instant where sliding time window starts";
    SI.Time t[nBuffer] "Time instants";
      Boolean b[nBuffer] "Values at corresponding time instants";
      Integer first "Index of first element in buffer";
      Integer last "Index of last element in buffer";
      Integer nElem "Number of elements in the buffer";
     annotation (Documentation(info="<html>
<p>
The memory of a sliding time window of length <code>T</code>: a ring buffer of at most
<a href=\"modelica://Requirements.Internal.SlidingWindow\">nBuffer</a> pairs (<code>t[i]</code>, <code>b[i]</code>),
each the instant at which a Boolean signal changed and its value from then on. <code>first</code> is the index of
the newest element, <code>last</code> the index of the oldest one, <code>nElem</code> the number of elements
(<code>first = last = 0</code> when the buffer is empty); the indices wrap around from nBuffer to 1.
<code>t0</code> is the instant at which the window started (the start of the simulation), so that the time
before it is not counted. The record is created with <a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>,
updated with <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>, and read with the other
functions of <a href=\"modelica://Requirements.Internal.SlidingWindow\">SlidingWindow</a>; its fields should not be
written directly.
</p>
</html>"));
   end Buffer;

   function init "Initialize a sliding window buffer"
      extends Modelica.Icons.Function;
    input SI.Time T "Length of window";
    input SI.Time t0 "Initial time instant";
      output Buffer buffer = Buffer(T=T, t0=t0, t=fill(0, nBuffer), b=fill(false, nBuffer), first=0, last=0, nElem=0) "Initialized buffer";
   algorithm
     annotation (Documentation(info="<html>
<p>
Returns an empty <a href=\"modelica://Requirements.Internal.SlidingWindow.Buffer\">Buffer</a> for a sliding time
window of length <code>T</code> that starts at <code>t0</code>: all times 0, all values false,
<code>first = last = nElem = 0</code>. The checks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> call it at initialization:
the duration checks (e.g. <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinDuration\">MinDuration</a>) as
<code>buffer = push(init(window, time), time, check)</code>, so that the first element is the value of the
checked signal at the start time; the counting checks (e.g.
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>) start with this empty buffer:
a signal that is already true at the start time is not a rising edge.
</p>
</html>"));
   end init;

   impure function push
    "Store an element on the sliding window buffer and remove elements that are older as the window length"
      extends Modelica.Icons.Function;
      import Modelica.Utilities.Streams.print;
      input Buffer buffer "Memory of sliding window";
      input Real t "Time instant of v to be stored in buffer";
      input Boolean b=false
      "Value b at time instant t to be stored in buffer";
      output Buffer newBuffer "Updated memory of sliding window";
  protected
      constant Real eps = 1000*Modelica.Constants.eps "Relative tolerance of the window length";
    SI.Time tOld=t - (1 - eps)*buffer.T "Elements at or before this instant have left the window";
      Integer first = buffer.first "Index of the newest element";
      Integer last = buffer.last "Index of the oldest element";
      Integer nElem = buffer.nElem "Number of elements";
      Boolean finished=false "= true, if the removal of old elements has stopped in the upper part of the ring";
      Integer i = 0 "Index of the element being checked";
   algorithm
      // Remove old values from buffer
      if nElem > 0 then
        if last > first then
           i :=last;
           while i <= nBuffer loop
              if buffer.t[i] <= tOld then
                 i :=i + 1;
                 nElem :=nElem - 1;
              else
                 finished :=true;
                 break;
              end if;
           end while;
           last :=if i > nBuffer then 1 else i;
         end if;

        if not finished then
           i :=last;
           while i <= first loop
              if buffer.t[i] <= tOld then
                 i :=i + 1;
                 nElem :=nElem - 1;
               else
                 break;
               end if;
            end while;
        end if;

        if nElem > 0 then
           last :=i;
        else
           first :=0;
           last :=0;
        end if;
      end if;

      // Buffer too small: print warning and drop the oldest element to make room for the new one
      newBuffer :=buffer;
      if nElem >= nBuffer then
         print("... warning: buffer of sliding window too small at time = " +String(t) + " s (results will be for smaller sliding time window)");
         newBuffer.t0 :=buffer.t[last];
         last :=if last + 1 <= nBuffer then last + 1 else 1;
         nElem :=nElem - 1;
      end if;

      // Store time and value in buffer
      if nElem > 0 then
         first :=if first + 1 <= nBuffer then first + 1 else 1;
      else
         first :=1;
         last :=1;
      end if;
      nElem :=nElem + 1;
      newBuffer.first :=first;
      newBuffer.last :=last;
      newBuffer.nElem :=nElem;
      newBuffer.t[first] :=t;
      newBuffer.b[first] :=b;
      annotation(__iti_Impure = true, Documentation(info="<html>
<p>
Stores the pair (<code>t</code>, <code>b</code>) as the newest element of the buffer and returns the updated
buffer. First, all elements that have left the window are removed, those with
<code>buffer.t[i] &le; t - (1 - eps)*T</code> (eps = 1000*Modelica.Constants.eps, so that an element exactly one
window length old is removed despite rounding), as in
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>. Then the new element is
written at the index after the newest one, wrapping around from nBuffer to 1.
</p>
<p>
If the buffer is full (<code>nElem &ge; nBuffer</code> after the removal), the warning
\"buffer of sliding window too small\" is printed and the oldest element is dropped to make room, so that the
buffer keeps at most nBuffer elements; <code>t0</code> is set to the time of the dropped element, so the
duration functions count from there and the results hold for a shorter window. The function is impure because
of this print. It is called by the blocks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>: by the duration checks
(MinDuration, MaxAccumulatedDuration, ...) at every change of the checked Boolean signal, with its new value, so
consecutive elements alternate between true and false (which
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> assume); by the
counting checks (MinRising, MaxFrequency, ...) at every rising edge, with the default <code>b = false</code>, where
only the number of elements matters.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: a full buffer drops its oldest element before the new one is stored
(before, the new element overwrote the oldest one without moving <code>last</code>, and <code>nElem</code> grew
beyond nBuffer); tested by <a href=\"modelica://Requirements.Internal.TestSlidingWindow.testFullBuffer\">TestSlidingWindow.testFullBuffer</a>.</p>
</html>"));
   end push;

   function removeOldest
    "Remove all elements from the buffer that are about to leave the sliding time window"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      input Real t "Actual time instant";
      output Buffer newBuffer "Updated memory of sliding window";
  protected
      constant Real eps = 1000*Modelica.Constants.eps "Relative tolerance of the window length";
    SI.Time tOld=t - (1 - eps)*buffer.T "Elements at or before this instant have left the window";
      Integer first = buffer.first "Index of the newest element";
      Integer last = buffer.last "Index of the oldest element";
      Integer nElem = buffer.nElem "Number of elements";
      Boolean finished=false "= true, if the removal of old elements has stopped in the upper part of the ring";
      Integer i = 0 "Index of the element being checked";
   algorithm
      // Remove old values from buffer
      if nElem > 0 then
        if last > first then
           i :=last;
           while i <= nBuffer loop
              if buffer.t[i] <= tOld then
                 i :=i + 1;
                 nElem :=nElem - 1;
              else
                 finished :=true;
                 break;
              end if;
           end while;
           last :=if i > nBuffer then 1 else i;
        end if;

        if not finished then
           i :=last;
           while i <= first loop
              if buffer.t[i] <= tOld then
                 i :=i + 1;
                 nElem :=nElem - 1;
               else
                 break;
               end if;
            end while;
        end if;

        if nElem > 0 then
           last :=i;
        else
           first :=0;
           last :=0;
        end if;
     end if;

     newBuffer :=buffer;
     newBuffer.first :=first;
     newBuffer.last :=last;
     newBuffer.nElem :=nElem;
     annotation (Documentation(info="<html>
<p>
Removes from the buffer all elements, starting with the oldest one, whose time is at or before
<code>t - (1 - eps)*T</code> (eps = 1000*Modelica.Constants.eps), i.e. that have left the sliding time window
at the instant <code>t</code>, and returns the updated buffer; an emptied buffer gets <code>first = last = 0</code>.
Unlike <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> it stores no new element. The
counting blocks of <a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>
(<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>, MaxRising, BandRising,
MaxFrequency, MaxRisingFrequency) call it at the time event
<a href=\"modelica://Requirements.Internal.SlidingWindow.nextLeaving\">nextLeaving</a> announces, when the oldest
element leaves the window, and then count the remaining elements with
<a href=\"modelica://Requirements.Internal.SlidingWindow.numberOfValues\">numberOfValues</a>.
</p>
</html>"));
   end removeOldest;

   function nextLeaving
    "Return time instant when the oldest element is leaving the buffer"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      input Real t "Actual time instant";
    output SI.Time t_next
      "Next time instant where the oldest value (t,b) in the buffer is leaving the time window";
   algorithm
      t_next :=if buffer.nElem > 0 then buffer.t[buffer.last] + buffer.T else
                                        t - buffer.T - buffer.T;
      annotation(Inline=true, Documentation(info="<html>
<p>
Returns the instant at which the oldest element of the buffer leaves the sliding time window,
<code>buffer.t[buffer.last] + T</code>. If the buffer is empty, it returns <code>t - 2*T</code>, an instant in
the past, so that the condition <code>time &gt;= pre(t_next)</code> of the caller does not become true again
until the next element is stored. The counting checks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> (e.g.
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>) store it as
<code>t_next</code> after every update and call
<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a> at that instant.
</p>
</html>"));
   end nextLeaving;

   function firstValue "Returns the newest value"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      output Boolean b "Newest value";
   algorithm
      assert(buffer.nElem > 0, "No value in buffer");
      b := buffer.b[buffer.first];
     annotation (Documentation(info="<html>
<p>
Returns the Boolean value of the newest element of the buffer (index <code>first</code>), the value the
signal has had since its last change. It asserts that the buffer is not empty. The time of this element is
<code><a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>(buffer, 1)</code>; the oldest
value is returned by <a href=\"modelica://Requirements.Internal.SlidingWindow.lastValue\">lastValue</a>. Used by
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> to decide
whether the phase that is still running counts.
</p>
</html>"));
   end firstValue;

   function lastValue "Returns the oldest value"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      output Boolean b "Oldest value";
   algorithm
      assert(buffer.nElem > 0, "No value in buffer");
      b := buffer.b[buffer.last];
     annotation (Documentation(info="<html>
<p>
Returns the Boolean value of the oldest element of the buffer (index <code>last</code>), the value of the
signal at the oldest change still in the sliding window. It asserts that the buffer is not empty. The time
of this element is <code><a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>(buffer, nElem)</code>;
the newest value is returned by <a href=\"modelica://Requirements.Internal.SlidingWindow.firstValue\">firstValue</a>.
Used by <a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a>: if the oldest
value is false, the signal was true before it, from the start of the window on.
</p>
</html>"));
   end lastValue;

   function indexValue "Returns the value at buffer index"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      input Integer index(min=1)
      "Index of time value (index >= 1; index=1: first)";
      output Boolean b "Value at buffer index";
  protected
      Integer first = buffer.first "Index of the newest element in the ring";
      Integer nElem = buffer.nElem "Number of elements";
   algorithm
      assert(index >= 1 and index <= nElem, "Index not in range 1 ... buffer.nElem");

      if first >= index then
         b :=buffer.b[first - index + 1];
      else
         b :=buffer.b[nBuffer - (index - first) + 1];
      end if;
     annotation (Documentation(info="<html>
<p>
Returns the Boolean value of the element at position <code>index</code> of the buffer, counted from the newest
element: <code>index = 1</code> is the newest element (as <a href=\"modelica://Requirements.Internal.SlidingWindow.firstValue\">firstValue</a>),
<code>index = nElem</code> the oldest one (as <a href=\"modelica://Requirements.Internal.SlidingWindow.lastValue\">lastValue</a>).
The position is mapped to the index in the ring, wrapping around below 1 to nBuffer. It asserts
<code>1 &le; index &le; nElem</code>. The time of the same element is returned by
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>. Used by
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> to assert
that the values alternate.
</p>
</html>"));
   end indexValue;

   function indexTime "Returns the time value at buffer index"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      input Integer index(min=1)
      "Index of time value (index >= 1; index=1: first)";
    output SI.Time t "Time value at index of buffer";
  protected
      Integer first = buffer.first "Index of the newest element in the ring";
      Integer nElem = buffer.nElem "Number of elements";
   algorithm
      assert(index >= 1 and index <= nElem, "Index not in range 1 ... buffer.nElem");

      if first >= index then
         t :=buffer.t[first - index + 1];
      else
         t :=buffer.t[nBuffer - (index - first) + 1];
      end if;
     annotation (Documentation(info="<html>
<p>
Returns the time instant of the element at position <code>index</code> of the buffer, counted from the newest
element: <code>index = 1</code> is the newest element, <code>index = nElem</code> the oldest one. The position
is mapped to the index in the ring, wrapping around below 1 to nBuffer. It asserts
<code>1 &le; index &le; nElem</code>. The value of the same element is returned by
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexValue\">indexValue</a>. Used by
<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a> and
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a> to read the
instants at which the signal changed.
</p>
</html>"));
   end indexTime;

   function numberOfValues "Returns the number of values in the buffer"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
      output Integer result "Number of values in the buffer";
   algorithm
      result :=buffer.nElem;
      annotation(Inline=true, Documentation(info="<html>
<p>
Returns the number of elements currently stored in the buffer, <code>buffer.nElem</code> (0 for an empty
buffer, at most <a href=\"modelica://Requirements.Internal.SlidingWindow\">nBuffer</a>; when the buffer is
full, <a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a> drops the oldest element). The counting checks of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a> (e.g.
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MinRising\">MinRising</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxFrequency\">MaxFrequency</a>) push one element per
rising edge and remove the elements that leave the window, so this is the number of rising edges in the
sliding time window.
</p>
</html>"));
   end numberOfValues;

   function maxDuration
    "Returns the maximum duration where buffer value is true in the sliding time window"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
    input SI.Time t "Actual time instant";
      input Boolean b = false
      "Actual value at t (used if no element is in the buffer)";
    output SI.Time duration
      "Maximum duration where buffer value is true in window";
  protected
    SI.Time T=buffer.T "Length of the sliding time window";
    SI.Time t1 "End of the true phase being evaluated (the newer instant)";
    SI.Time t2 "Start of the true phase being evaluated (the older instant)";
      Integer nElem = buffer.nElem "Number of elements";
      Integer iStart "Position of the first element that starts a closed true phase";
   algorithm
      if nElem < 1 then
         duration :=if b then min(T, t-buffer.t0) else 0;
         return;
      end if;

      if firstValue(buffer) then
         t1 :=indexTime(buffer, 1);
         duration :=max(0, min(t - t1, T));
         iStart :=3;
      else
         duration :=0;
         iStart :=2;
      end if;

      for i in iStart:2:nElem loop
         assert( not indexValue(buffer,i - 1) and indexValue(buffer,i), "Values in buffer not correct");
         t1 :=indexTime(buffer, i - 1);
         t2 :=indexTime(buffer, i);
         if t1 <= t - T then
            return;
         end if;
         if t2 > t - T then
            duration := max(duration, t1-t2);
         else
            duration := max(duration, t1-(t-T));
            return;
         end if;
      end for;

      if not lastValue(buffer) then
         t1 :=indexTime(buffer, nElem);
         t2 :=max(buffer.t0, t - T);
         if t1 > t2 then
            duration :=max(duration, t1 - t2);
         end if;
      end if;
     annotation (Documentation(info="<html>
<p>
Returns the longest duration, within the sliding time window <code>[t - T, t]</code>, of a phase in which the
Boolean signal stored in the buffer was true. The buffer must hold the instants at which the signal changed,
with alternating values (as stored by the duration checks with
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a>); this is asserted.
</p>
<p>
The phases are evaluated from the newest to the oldest one: a running true phase (newest value true) counts
from its start to <code>t</code>; every closed true phase from its start to its end, clipped to the window; and
if the oldest value is false, the signal was true before it, from <code>max(t0, t - T)</code> on. An empty buffer
means that the signal has not changed in the window: then the duration is <code>min(T, t - t0)</code> if the
current value <code>b</code> is true, else 0. Phases are not merged, and every duration is at most <code>T</code>.
</p>
<p>
Used by <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinDuration\">ChecksInSlidingWindow.MinDuration</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxDuration\">MaxDuration</a> and
<a href=\"modelica://Requirements.ChecksInSlidingWindow.BandDuration\">BandDuration</a>; tested by
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testMaxDuration\">TestSlidingWindow.testMaxDuration</a>.
The sum of the durations instead of their maximum is
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a>.
</p>
</html>"));
   end maxDuration;

   function accumulatedDuration
    "Returns the accumulated duration where buffer value is true in the sliding time window"
      extends Modelica.Icons.Function;
      input Buffer buffer "Memory of sliding window";
    input SI.Time t "Actual time instant";
      input Boolean b = false
      "Actual value at t (used if no element is in the buffer)";
    output SI.Time duration
      "Accumulated duration where buffer value is true in window";
  protected
    SI.Time T=buffer.T "Length of the sliding time window";
    SI.Time t1 "End of the true phase being evaluated (the newer instant)";
    SI.Time t2 "Start of the true phase being evaluated (the older instant)";
      Integer nElem = buffer.nElem "Number of elements";
      Integer iStart "Position of the first element that starts a closed true phase";
   algorithm
      if nElem < 1 then
         duration :=if b then min(T, t-buffer.t0) else 0;
         return;
      end if;

      if firstValue(buffer) then
         t1 :=indexTime(buffer, 1);
         duration :=max(0, min(t - t1, T));
         iStart :=3;
      else
         duration :=0;
         iStart :=2;
      end if;

      for i in iStart:2:nElem loop
         assert( not indexValue(buffer,i - 1) and indexValue(buffer,i), "Values in buffer not correct");
         t1 :=indexTime(buffer, i - 1);
         t2 :=indexTime(buffer, i);
         if t1 <= t - T then
            return;
         end if;
         if t2 > t - T then
            duration := duration + (t1-t2);
         else
            duration := duration + (t1-(t-T));
            return;
         end if;
      end for;

      if not lastValue(buffer) then
         t1 :=indexTime(buffer, nElem);
         t2 :=max(buffer.t0, t - T);
         if t1 > t2 then
            duration := duration + (t1 - t2);
         end if;
      end if;
     annotation (Documentation(info="<html>
<p>
Returns the total duration, within the sliding time window <code>[t - T, t]</code>, of all phases in which the
Boolean signal stored in the buffer was true. The buffer must hold the instants at which the signal changed,
with alternating values (as stored by the duration checks with
<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a>); this is asserted.
</p>
<p>
The algorithm is that of <a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a>,
with the durations of the true phases added instead of their maximum taken: a running true phase counts from
its start to <code>t</code>, every closed true phase clipped to the window, and, if the oldest value is false,
the true phase before it from <code>max(t0, t - T)</code> on. For an empty buffer the result is
<code>min(T, t - t0)</code> if the current value <code>b</code> is true, else 0.
</p>
<p>
Used by <a href=\"modelica://Requirements.ChecksInSlidingWindow.MinAccumulatedDuration\">ChecksInSlidingWindow.MinAccumulatedDuration</a>,
<a href=\"modelica://Requirements.ChecksInSlidingWindow.MaxAccumulatedDuration\">MaxAccumulatedDuration</a> and
<a href=\"modelica://Requirements.ChecksInSlidingWindow.BandAccumulatedDuration\">BandAccumulatedDuration</a>; tested by
<a href=\"modelica://Requirements.Internal.TestSlidingWindow.testAccumulatedDuration\">TestSlidingWindow.testAccumulatedDuration</a>.
</p>
</html>"));
   end accumulatedDuration;
  annotation (Documentation(info="<html>
<p>
Implementation of the sliding time windows of
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>. A Boolean signal is
represented by the instants at which it changed, stored in a ring buffer, the record
<a href=\"modelica://Requirements.Internal.SlidingWindow.Buffer\">Buffer</a>, together with the window length
<code>T</code>. The functions create the buffer (<a href=\"modelica://Requirements.Internal.SlidingWindow.init\">init</a>),
store a change (<a href=\"modelica://Requirements.Internal.SlidingWindow.push\">push</a>), remove the elements that
left the window (<a href=\"modelica://Requirements.Internal.SlidingWindow.removeOldest\">removeOldest</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.nextLeaving\">nextLeaving</a>), read elements
(<a href=\"modelica://Requirements.Internal.SlidingWindow.firstValue\">firstValue</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.lastValue\">lastValue</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexValue\">indexValue</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.indexTime\">indexTime</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.numberOfValues\">numberOfValues</a>) and evaluate the window
(<a href=\"modelica://Requirements.Internal.SlidingWindow.maxDuration\">maxDuration</a>,
<a href=\"modelica://Requirements.Internal.SlidingWindow.accumulatedDuration\">accumulatedDuration</a>).
</p>
<p>
The size of the buffer is fixed by the constant <code>nBuffer = 20</code>: at most 20 changes (or rising edges)
can be held in one window. If more occur, <code>push</code> prints a warning and the result of the check may not
be correct (as stated in the documentation of the <a href=\"modelica://Requirements\">Requirements</a> package). The functions are tested by
<a href=\"modelica://Requirements.Internal.TestSlidingWindow\">TestSlidingWindow</a>.
</p>
</html>"),
__CMP_Evidence(schema = "0.3", updated = "2026-12-29T07:02:09Z",
      semanticHash = "46a857caa30efb6682a61597b77f3af5258b0b582d657b27db2230b19df10d58",
      effects = {
        __CMP_Effect(id = "ring-buffer.durations", provides = {"maxDuration",
          "accumulatedDuration"},
          covers = {"maxDuration",
            "accumulatedDuration"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "ring-buffer.durations/definition",
            referent = "closed-form",
            statement = "The longest and the accumulated duration from the ring buffer equal the lengths of the intervals pushed, also after the buffer has overflowed",
            tolerance = "library test functions stop the run on a deviation above their own eps, checked in every establishing test",
            domain = "as run: arguments = up to 25 changes in a buffer of 20 elements",
            evidence = "report sec 3.3; Testing.Functions.SlidingWindow.OwnTests")}),
        __CMP_Effect(id = "ring-buffer.contents", provides = {"push",
          "removeOldest",
          "numberOfValues",
          "nextLeaving"},
          covers = {"init",
            "push",
            "removeOldest",
            "nextLeaving",
            "firstValue",
            "lastValue",
            "indexValue",
            "indexTime",
            "numberOfValues"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "ring-buffer.contents/definition",
            referent = "closed-form",
            statement = "The buffer holds exactly the values of the last window, in order; a value exactly one window old has left, and nextLeaving is the instant at which the oldest one leaves, or two windows back for an empty buffer",
            tolerance = "exact; instants 1e-9 s, checked in every establishing test",
            domain = "as run: arguments = one window of 4 s, 28 values, once around the ring of 20 elements",
            evidence = "report sec 3.3; Testing.Functions.SlidingWindow.Contents")})}));
end SlidingWindow;
