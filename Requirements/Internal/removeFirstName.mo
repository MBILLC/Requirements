within Requirements.Internal;
function removeFirstName "Remove first name of a Modelica path name"
   extends Modelica.Icons.Function;
   import Modelica.Utilities.Strings.*;
   input String path "Modelica path name, e.g. \"Root.a.b\"";
   output String tail
    "= path where part upto first \".\" is removed (if \".\" not present, tail=path)";
protected
   Integer startIndex "Index of the first \".\" in path (0 if none)";
   Integer endIndex "Length of path";
algorithm
   startIndex :=find(path, ".");
   endIndex :=length(path);
   if startIndex == 0 or endIndex <= startIndex then
      tail :=path;
   else
      tail :=substring(path, startIndex + 1,  endIndex);
   end if;
  annotation (Documentation(info="<html>
<p>
Returns the Modelica path name <code>path</code> without its first name and the following dot:
<code>removeFirstName(\"Root.a.b\") = \"a.b\"</code>. If <code>path</code> contains no dot, or the first
dot is its last character, <code>path</code> is returned unchanged. The counterpart is
<a href=\"modelica://Requirements.Internal.getFirstName\">getFirstName</a>.
</p>
<p>
The first name of an instance path is the name of the simulated root model. The function removes it from
the requirement names in the summary of
<a href=\"modelica://Requirements.Internal.printViolationsToOutput\">printViolationsToOutput</a>, and
the FFT blocks of <a href=\"modelica://Requirements.ChecksInFixedWindow_withFFT\">ChecksInFixedWindow_withFFT</a>
use it to build the names of their result files from their instance name.
</p>
</html>"));
end removeFirstName;
