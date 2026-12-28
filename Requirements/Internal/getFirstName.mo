within Requirements.Internal;
function getFirstName "Get first name of a Modelica path name"
   extends Modelica.Icons.Function;
   import Modelica.Utilities.Strings.*;
   input String path "Modelica path name, e.g. \"Root.a.b\"";
   output String head
    "= path upto but not including the first \".\" (if \".\" not present, head=path)";
protected
   Integer startIndex "Index of the first \".\" in path (0 if none)";
algorithm
   startIndex :=find(path, ".");
   if startIndex == 0 then
      head :=path;
   elseif startIndex == 1 then
      head := "";
   else
      head :=substring(path, 1,  startIndex-1);
   end if;
  annotation (Documentation(info="<html>
<p>
Returns the first name of the Modelica path name <code>path</code>, the part before the first dot:
<code>getFirstName(\"Root.a.b\") = \"Root\"</code>. If <code>path</code> contains no dot, <code>path</code> is
returned; if it starts with a dot, the empty string. The counterpart is
<a href=\"modelica://Requirements.Internal.removeFirstName\">removeFirstName</a>.
</p>
<p>
Applied to <code>getInstanceName()</code>, it gives the name of the simulated root model.
<a href=\"modelica://Requirements.Verify.PrintViolations\">Verify.PrintViolations</a> uses it for the default
names of the log file and the HTML report (<code>&lt;root name&gt;_log.txt</code>, <code>&lt;root name&gt;_log.html</code>)
and for the heading of the summary; the FFT blocks of
<a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a> use it for the
name of their result directory.
</p>
</html>"));
end getFirstName;
