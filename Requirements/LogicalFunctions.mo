within Requirements;
package LogicalFunctions
  "Library of logical functions (2-/3-/4-valued logical operators without memory)"
  extends Modelica.Icons.Package;

  function card
    "Returns the number of elements of a Boolean vector that are true"
    extends Modelica.Icons.Function;
    input Boolean b[:] "Boolean vector";
    output Integer result "Number of true entries";
  algorithm
    result :=sum(if b[i] then 1 else 0 for i in 1:size(b, 1));
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>card</b>(b);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns the number of true-elements of Boolean vector b
(0, if no element is true; size(b,1), if all elements are true).
It is used, for example, by <a href=\"modelica://Requirements.LogicalFunctions.oneTrue\">oneTrue</a>.
For vectors of <a href=\"modelica://Requirements.Types.Property\">Property</a> values use
<a href=\"modelica://Requirements.LogicalFunctions.cardSatisfied\">cardSatisfied</a>,
<a href=\"modelica://Requirements.LogicalFunctions.cardViolated\">cardViolated</a>,
<a href=\"modelica://Requirements.LogicalFunctions.cardUndecided\">cardUndecided</a> or
<a href=\"modelica://Requirements.LogicalFunctions.cardUndefined\">cardUndefined</a>.
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.card\">example</a> calling the function as:
</p>

<blockquote>
nTrueElements = card( b )<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/card.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Reduction written over the indices <code>1:size(.,1)</code> instead of over the elements; the same count, and it compiles in Modelon Impact, which fails to scalarize the element form (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end card;

  function exists
    "Returns true if at least one element of a Boolean vector is true ('or' of all elements)"
    extends Modelica.Icons.Function;
    input Boolean b[:] "Boolean vector";
    output Boolean result "= true, if at least one element of b is true";
  algorithm
    result :=card(b) > 0;
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>exists</b>(b);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns true if at least one element of the Boolean vector b is true.
Otherwise, the function returns false.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.exists\">example</a> calling the function as:
</p>

<blockquote>
Boolean atleastOnePumpActive = exists({pumps[i].isActive <b>for</b> i <b>in</b> 1:size(pumps,1)})
</blockquote>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/exists.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
Note, the same result can be achieved with the max(..) built-in operator:
</p>

<p>
<blockquote>
Boolean atleastOnePumpActive2 = max(pumps[i].isActive <b>for</b> i <b>in</b> 1:size(pumps,1))
</blockquote>
</p>
</html>"));
  end exists;

  function forall
    "Returns true if all elements of a Boolean vector are true ('and' of all elements)"
    extends Modelica.Icons.Function;
    input Boolean b[:] "Boolean vector";
    output Boolean result "= true, if all elements of b are true";
  algorithm
    result :=card(b) == size(b, 1);
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>forall</b>(b);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns true if all elements of the Boolean vector b are true.
Otherwise, the function returns false.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.forall\">example</a> calling the function as:
</p>

<blockquote>
<p>
Boolean noCavitation = forall({pumps[i].p_a > p_cavitate <b>for</b> i <b>in</b> 1:size(pumps,1)})
</p>
</blockquote>


<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/forall.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

<p>
Note, the same result can be achieved with the min(..) built-in operator:
</p>

<p>
<blockquote>
Boolean noCavitation2 = min(pumps[i].p_a > p_cavitate <b>for</b> i <b>in</b> 1:size(pumps,1));
</blockquote>
</p>
</html>"));
  end forall;

  function implies
    "Returns check as long as the condition is true, otherwise returns true"
    extends Modelica.Icons.Function;
    input Boolean condition "Condition under which check must hold";
    input Boolean check "Value that must be true while condition is true";
    output Boolean result "= check, if condition is true, otherwise true (logical implication condition => check)";
  algorithm
    result :=if condition then check else true;

    annotation (Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>implies</b>(condition, check);
</p></blockquote>

<h4>Description</h4>
<p>
If condition is true, the function returns check. Otherwise, it returns true.
This is the Boolean (2-valued) logical implication <code>condition =&gt; check</code>,
i.e., <code>not condition or check</code>. A false condition makes the result true, so
the function cannot distinguish \"not applicable\" from \"satisfied\". If this distinction
is needed, use <a href=\"modelica://Requirements.LogicalFunctions.during\">during</a>, which
returns a <a href=\"modelica://Requirements.Types.Property\">Property</a> that is Undefined
while the condition is false.
</p>


<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.implies\">example</a> calling the function as:
</p>

<blockquote>
property = implies(condition,check)<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/implies.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
  end implies;

  function first "Returns the value of the first element of a Boolean vector"
    extends Modelica.Icons.Function;
    input Boolean b[:] "Boolean vector";
    output Boolean result "Value of the first entry";
  algorithm
    result := b[1];
    annotation(Inline=true, Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
<b>first</b>(b);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns the value of the first element of a Boolean vector b, i.e., b[1].
The vector must have at least one element. It is typically used with Boolean vectors
whose elements are ordered in time or in sequence, together with
<a href=\"modelica://Requirements.LogicalFunctions.last\">last</a>.
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.first\">example</a> calling the function as:
</p>

<blockquote>
firstBooleanElement = first( b ) <br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/first.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
  end first;

  function last "Returns the value of the last element of a Boolean vector"
    extends Modelica.Icons.Function;
    input Boolean b[:] "Boolean vector";
    output Boolean result "Value of last entry";
  algorithm
    result := b[size(b, 1)];
    annotation(Inline=true, Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
<b>last</b>(b);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns the value of the last element of a Boolean vector b, i.e., b[size(b,1)].
The vector must have at least one element. It is typically used with Boolean vectors
whose elements are ordered in time or in sequence, together with
<a href=\"modelica://Requirements.LogicalFunctions.first\">first</a>.
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.last\">example</a> calling the function as:
</p>

<blockquote>
lastBooleanElement = last( b )<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/last.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
  end last;

  function oneTrue
    "Returns true if exactly one element of a Boolean vector is true ('xor' of all elements)"
    extends Modelica.Icons.Function;
    input Boolean b[:] "Boolean vector";
    output Boolean result "= true, if exactly one element of b is true";
  algorithm
    result := card(b) == 1;
    annotation(Inline=true, Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
<b>oneTrue</b>(b);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns  true if exactly one element of a Boolean vector is true ('xor' of all elements).
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.oneTrue\">example</a> calling the function as:
</p>

<blockquote>
oneTrueElement = oneTrue( b )<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/oneTrue.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

</html>"));
  end oneTrue;

  function PropertyToBoolean
    "Convert  Property (Violated, Undecided, Satisfied, Undefined) to Boolean (false, true)"
     import Requirements.Types.Property;
     extends Modelica.Icons.Function;

     input Requirements.Types.Property u
      "Property to be mapped to Boolean";
     input Boolean undecided=false "Boolean value of Property.Undecided";
     input Boolean undefined=false "Boolean value of Property.Undefined (not applicable)";
    output Boolean y "Boolean as Property";
  algorithm
    y :=if u == Property.Satisfied then true else (if u == Property.Undecided
       then undecided else (if u == Property.Undefined then undefined else false));

    annotation (Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
y = <b>PropertyToBoolean</b>(u);<br>
y = <b>PropertyToBoolean</b>(u, undecided);<br>
y = <b>PropertyToBoolean</b>(u, undecided, undefined);
</p></blockquote>

<h4>Description</h4>
<p>
The function converts a value u of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a> to a Boolean:
</p>
<ul>
<li> Satisfied is mapped to true.</li>
<li> Undecided is mapped to the value of input <code>undecided</code> (default: false).</li>
<li> Undefined is mapped to the value of input <code>undefined</code> (default: false).</li>
<li> Violated is mapped to false.</li>
</ul>
<p>
The reverse conversion is <a href=\"modelica://Requirements.LogicalFunctions.BooleanToProperty\">BooleanToProperty</a>.
The block version of this conversion, with the same two choices as parameters, is
<a href=\"modelica://Requirements.LogicalBlocks.PropertyToBoolean\">LogicalBlocks.PropertyToBoolean</a>.
</p>
</html>", revisions="<html>
<p>2026-12-03, Model Based Innovation LLC: optional input <code>undefined</code> (default false, the previous
result), as parameter <code>undefined</code> of the block LogicalBlocks.PropertyToBoolean.</p>
</html>"));
  end PropertyToBoolean;

  function PropertyToInteger
    "Convert  Property (Violated, Undecided, Satisfied) to Integer (1,2,3)"
     import Requirements.Types.Property;
     extends Modelica.Icons.Function;

     input Requirements.Types.Property u
      "Property to be mapped to Integer";
    output Integer y "Integer as Property";
  algorithm
    y :=Integer(u);

    annotation (Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
y = <b>PropertyToInteger</b>(u);
</p></blockquote>

<h4>Description</h4>
<p>
The function converts a value u of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a> to its ordinal number
<code>Integer(u)</code>:
</p>
<ul>
<li> Violated = 1,</li>
<li> Undecided = 2,</li>
<li> Satisfied = 3,</li>
<li> Undefined = 4.</li>
</ul>
<p>
This is, for example, useful to plot a Property or to store it in an Integer signal.
The reverse conversion is <a href=\"modelica://Requirements.LogicalFunctions.IntegerToProperty\">IntegerToProperty</a>;
the block version is <a href=\"modelica://Requirements.LogicalBlocks.PropertyToInteger\">LogicalBlocks.PropertyToInteger</a>.
</p>
</html>"));
  end PropertyToInteger;

  function BooleanToProperty
    "Convert Boolean (false,true) to Property (Violated, Satisfied)"
     import Requirements.Types.Property;

     extends Requirements.Interfaces.PropertyFunction;
     input Boolean u "Boolean to be mapped to Property";
    output Requirements.Types.Property y "Boolean as Property";
  algorithm
     y :=if u then Property.Satisfied else Property.Violated;

    annotation (Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>BooleanToProperty</b>(check);
</p></blockquote>

<h4>Description</h4>
<p>
The function returns Satisfied if check=true and returns Violated, if check=false.
Satisfied and Violated are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.toProperty\">example</a> calling the function as:
</p>

<blockquote>
property = BooleanToProperty(check)<br>
</blockquote>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/toProperty.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

</html>"));

  end BooleanToProperty;

  function IntegerToProperty
    "Convert Integer (1,2,3,4) to Property (Violated, Undecided, Satisfied, Undefined)"
     import Requirements.Types.Property;

     extends Requirements.Interfaces.PropertyFunction;
     input Integer u "Integer to be mapped to Property";
    output Requirements.Types.Property y "Integer as Property";
  algorithm
    assert(u>=1 and u<=4, "Integer input u (=" + String(u) + ") cannot be converted to Property output (u = 1, 2, 3 or 4 required)");
    y :=if u == 4 then Property.Undefined else (if u == 3 then Property.Satisfied else (if u == 2 then Property.Undecided
       else Property.Violated));

    annotation (Documentation(info="<html>
<h4>Syntax</h4>

<blockquote><p>
y = <b>IntegerToProperty</b>(u);
</p></blockquote>

<h4>Description</h4>
<p>
The function converts an Integer u to the corresponding value of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>:
</p>
<ul>
<li> 1 is mapped to Violated,</li>
<li> 2 is mapped to Undecided,</li>
<li> 3 is mapped to Satisfied,</li>
<li> 4 is mapped to Undefined.</li>
</ul>
<p>
Any other value of u triggers an assertion. This is the inverse of
<a href=\"modelica://Requirements.LogicalFunctions.PropertyToInteger\">PropertyToInteger</a>.
The function extends <a href=\"modelica://Requirements.Interfaces.PropertyFunction\">Interfaces.PropertyFunction</a>
and therefore has the icon of a function returning a Property.
</p>
</html>"));
  end IntegerToProperty;

  function during
    "Return Satisfied when check is true as long as condition is true"
    import Requirements.Types.Property;
    extends Requirements.Interfaces.PropertyFunction;
    input Boolean condition "Verify check as long as condition = true";
    input Boolean check "As long as condition is true, check should be true";
    output Requirements.Types.Property result "Satisfied/Violated (check) if condition is true, otherwise Undefined";
  algorithm
    result :=if condition then
                (if check then Property.Satisfied else Property.Violated) else Property.Undefined;

    annotation (Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>during</b>(condition, check);
</p></blockquote>

<h4>Description</h4>
<p>
If condition is true, the function returns \"<a href=\"modelica://Requirements.Types.Property\">Property</a>(check)\"
(so either Satisfied or Violated). Otherwise, it returns Undefined: the property is not
applicable while its condition is false (before version 0.8.0 the function returned Undecided here).
Violated, Undecided, Satisfied and Undefined are the elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.during\">example</a> calling the function as:
</p>

<blockquote>
property = during(condition,check)<br>
</blockquote>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/during.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

</html>"),
      Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
          graphics));
  end during;

  function during3
    "Return Satisfied when check is Satisfied as long as condition is true (check: 4-valued logic)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Boolean condition "Verify check as long as condition = true";
    input Requirements.Types.Property check
      "As long as condition is true, check should be Satisfied";
    output Requirements.Types.Property result "check, if condition is true, otherwise Undefined";
  algorithm
    result :=if condition then check else Property.Undefined;

    annotation (Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>during3</b>(condition, check);
</p></blockquote>

<h4>Description</h4>
<p>
If condition is true, the function returns check (which must be of type
<a href=\"modelica://Requirements.Types.Property\">Property</a>). Otherwise, it returns Undefined:
the property is not applicable while its condition is false (before version 0.8.0 the function
returned Undecided here).
</p>

<h4>Example</h4>
<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.during3\">example</a> calling the function as:
</p>

<blockquote>
property = during3(condition,check)<br>
</blockquote>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/during3.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>

</html>"));
  end during3;

  function forall3
    "Returns Violated, if at least one element of the Property vector is Violated (superseded by and4All)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;

    input Types.Property p[:] "Property vector";
    output Types.Property result
      "= and4All(p) for a non-empty vector (Violated if one element is Violated, else Undecided if one is Undecided, else Satisfied if one is Satisfied, else Undefined); Undecided for the empty vector";
  algorithm
    if size(p,1) < 1 then
       result :=Property.Undecided;
       return;
    end if;
    result :=and4All(p);

    annotation(Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
<b>forall3</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
<b>Superseded by <a href=\"modelica://Requirements.LogicalFunctions.and4All\">and4All</a></b> since
version 0.8.0; kept for existing models. For a non-empty vector the function returns
<code>and4All(p)</code>: Property.Violated, if at least <b>one element</b> of Property vector p has value
Violated; else Undecided if one element is Undecided; else Satisfied if one element is Satisfied;
else Undefined (every element Undefined). Elements that are Undefined do not affect the result.
For the empty vector (dimension of p is 0) the function keeps its old result Undecided, where
and4All returns Undefined.
</p>

<h4>Example</h4>

<p>
The property is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.forall3\">example</a> calling the function as:
</p>

<blockquote>
properties = {during(pumps[i].isActive, check=pumps[i].p_a > p_cavitate) for i in 1:size(pumps,1)};<br>
result = forall3(properties);
</blockquote>

<p>
results in
</p>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/forall3_1.png\"></td>
    </tr>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/forall3_2.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>"));
  end forall3;

  function cardSatisfied
    "Returns the number of elements of a Property vector that are Satisfied"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property p[:] "Property vector";
    output Integer result "Number of Property.Satisfied entries";
  algorithm
    result :=sum(if p[i] == Property.Satisfied then 1 else 0 for i in 1:size(p, 1));
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
nSatisfied = <b>cardSatisfied</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
This function returns the number of Satisfied-elements of Property vector p.
</p>

<p>
Violated, Undecided, Satisfied and Undefined are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>
<p>
This function is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.CardProperties\">example</a> calling the function as:
</p>

<blockquote>
nSatisfied = cardSatisfied( p )<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/cardSatisfied.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Reduction written over the indices <code>1:size(.,1)</code> instead of over the elements; the same count, and it compiles in Modelon Impact, which fails to scalarize the element form (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end cardSatisfied;

  function cardUndecided
    "Returns the number of elements of a Property vector that are Undecided"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property p[:] "Property vector";
    output Integer result "Number of Property.Undecided entries";
  algorithm
    result :=sum(if p[i] == Property.Undecided then 1 else 0 for i in 1:size(p, 1));
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
nUndecided = <b>cardUndecided</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
This function returns the number of Undecided-elements of Property vector p.
</p>

<p>
Violated, Undecided, Satisfied and Undefined are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>
<p>
This function is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.CardProperties\">example</a> calling the function as:
</p>

<blockquote>
nUndecided = cardUndecided( p )<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/cardUndecided.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Reduction written over the indices <code>1:size(.,1)</code> instead of over the elements; the same count, and it compiles in Modelon Impact, which fails to scalarize the element form (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end cardUndecided;

  function cardViolated
    "Returns the number of elements of a Property vector that are Violated"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property p[:] "Property vector";
    output Integer result "Number of Property.Violated entries";
  algorithm
    result :=sum(if p[i] == Property.Violated then 1 else 0 for i in 1:size(p, 1));
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
nViolated = <b>cardViolated</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
This function returns the number of Violated-elements of Property vector p.
</p>

<p>
Violated, Undecided, Satisfied and Undefined are elements of enumeration
<a href=\"modelica://Requirements.Types.Property\">Property</a>.
</p>

<h4>Example</h4>
<p>
This function is demonstrated with the following
<a href=\"modelica://Requirements.Examples.Elementary.LogicalFunctions.CardProperties\">example</a> calling the function as:
</p>

<blockquote>
nViolated = cardViolated( p )<br>
</blockquote>

<table border=0 cellspacing=0 cellpadding=2>
<tr><td width=\"50\"></td>
    <td valign=\"bottom\"><img src=\"modelica://Requirements/Resources/Images/Examples/Textual/Elementary/LogicalFunctions/cardViolated.png\"></td>
    </tr>
<tr><td></td>
    <td align=\"center\">simulation result</td>
   </tr>
</table>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>

<tr><td valign=\"top\"> Sept. 14, 2026 </td>
    <td valign=\"top\"> Reduction written over the indices <code>1:size(.,1)</code> instead of over the elements; the same count, and it compiles in Modelon Impact, which fails to scalarize the element form (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end cardViolated;

  function cardUndefined
    "Returns the number of elements of a Property vector that are Undefined"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property p[:] "Property vector";
    output Integer result "Number of Property.Undefined entries";
  algorithm
    result :=sum(if p[i] == Property.Undefined then 1 else 0 for i in 1:size(p, 1));
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
nUndefined = <b>cardUndefined</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
This function returns the number of Undefined-elements of Property vector p
(the elements that are not applicable). Violated, Undecided, Satisfied and Undefined are
elements of enumeration <a href=\"modelica://Requirements.Types.Property\">Property</a>.
The reduction is written over the indices <code>1:size(p,1)</code> like the other card functions,
the form Modelon Impact scalarizes.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the fourth value Undefined (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end cardUndefined;

  function and4
    "4-valued logic 'and' of two Property values (ETL: Undefined is the neutral element)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property a "First operand";
    input Property b "Second operand";
    output Property result "= a and b";
  algorithm
    result :=if a == Property.Undefined then b
        elseif b == Property.Undefined then a
        elseif a == Property.Violated or b == Property.Violated then Property.Violated
        elseif a == Property.Undecided or b == Property.Undecided then Property.Undecided
        else Property.Satisfied;
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
result = <b>and4</b>(a, b);
</p></blockquote>

<h4>Description</h4>
<p>
The four-valued logic <b>and</b> of two <a href=\"modelica://Requirements.Types.Property\">Property</a>
values, with the extended temporal logic (ETL) table of EDF's ReqSysPro / CRML
(<code>CRML.Blocks.Logical4.and4</code>). Undefined (not applicable) is the neutral element:
<code>and4(Undefined, b) = b</code>. The table (rows a, columns b):
</p>

<blockquote>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\">a <b>and4</b> b</td>
    <td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"><b>Undefined</b></td></tr>
<tr><td valign=\"top\"><b>Violated</b></td>
    <td> Violated </td><td> Violated </td><td> Violated </td><td> Violated </td></tr>
<tr><td valign=\"top\"><b>Undecided</b></td>
    <td> Violated </td><td> Undecided </td><td> Undecided </td><td> Undecided </td></tr>
<tr><td valign=\"top\"><b>Satisfied</b></td>
    <td> Violated </td><td> Undecided </td><td> Satisfied </td><td> Satisfied </td></tr>
<tr><td valign=\"top\"><b>Undefined</b></td>
    <td> Violated </td><td> Undecided </td><td> Satisfied </td><td> Undefined </td></tr>
</table>
</blockquote>

<p>
On {Violated, Undecided, Satisfied} this is the three-valued (Kleene) <b>and</b> the library had
before version 0.8.0. The operator is commutative, associative and idempotent, and De Morgan's
laws hold with <a href=\"modelica://Requirements.LogicalFunctions.or4\">or4</a> and
<a href=\"modelica://Requirements.LogicalFunctions.not4\">not4</a>; absorption and distributivity
do <b>not</b> hold (see <a href=\"modelica://Requirements.Types.Property\">Property</a>), so an
expression over Property values must be evaluated as written, never simplified.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the fourth value Undefined (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end and4;

  function or4
    "4-valued logic 'or' of two Property values (ETL: Undefined is the neutral element)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property a "First operand";
    input Property b "Second operand";
    output Property result "= a or b";
  algorithm
    result :=if a == Property.Undefined then b
        elseif b == Property.Undefined then a
        elseif a == Property.Satisfied or b == Property.Satisfied then Property.Satisfied
        elseif a == Property.Undecided or b == Property.Undecided then Property.Undecided
        else Property.Violated;
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
result = <b>or4</b>(a, b);
</p></blockquote>

<h4>Description</h4>
<p>
The four-valued logic <b>or</b> of two <a href=\"modelica://Requirements.Types.Property\">Property</a>
values, with the extended temporal logic (ETL) table of EDF's ReqSysPro / CRML
(<code>CRML.Blocks.Logical4.or4</code>). Undefined (not applicable) is the neutral element:
<code>or4(Undefined, b) = b</code>. The table (rows a, columns b):
</p>

<blockquote>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\">a <b>or4</b> b</td>
    <td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"><b>Undefined</b></td></tr>
<tr><td valign=\"top\"><b>Violated</b></td>
    <td> Violated </td><td> Undecided </td><td> Satisfied </td><td> Violated </td></tr>
<tr><td valign=\"top\"><b>Undecided</b></td>
    <td> Undecided </td><td> Undecided </td><td> Satisfied </td><td> Undecided </td></tr>
<tr><td valign=\"top\"><b>Satisfied</b></td>
    <td> Satisfied </td><td> Satisfied </td><td> Satisfied </td><td> Satisfied </td></tr>
<tr><td valign=\"top\"><b>Undefined</b></td>
    <td> Violated </td><td> Undecided </td><td> Satisfied </td><td> Undefined </td></tr>
</table>
</blockquote>

<p>
<code>or4(a, b) = not4(and4(not4(a), not4(b)))</code> (De Morgan). See
<a href=\"modelica://Requirements.LogicalFunctions.and4\">and4</a> for the laws that hold and the ones that
do not.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the fourth value Undefined (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end or4;

  function not4
    "4-valued logic 'not' of a Property value (ETL: Undecided and Undefined are fixed)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property a "Operand";
    output Property result "= not a";
  algorithm
    result :=if a == Property.Satisfied then Property.Violated
        elseif a == Property.Violated then Property.Satisfied
        else a;
    annotation(Inline=true, Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
result = <b>not4</b>(a);
</p></blockquote>

<h4>Description</h4>
<p>
The four-valued logic <b>not</b> of a <a href=\"modelica://Requirements.Types.Property\">Property</a>
value (<code>CRML.Blocks.Logical4.not4</code>): Satisfied and Violated are exchanged, Undecided and
Undefined are fixed (a property that is not decided, or not applicable, stays so under negation).
</p>

<blockquote>
<table border=1 cellspacing=0 cellpadding=2>
<tr><td valign=\"top\"> a </td>
    <td valign=\"top\"><b>Violated</b></td>
    <td valign=\"top\"><b>Undecided</b></td>
    <td valign=\"top\"><b>Satisfied</b></td>
    <td valign=\"top\"><b>Undefined</b></td></tr>
<tr><td valign=\"top\"><b>not4</b> a</td>
    <td> Satisfied </td><td> Undecided </td><td> Violated </td><td> Undefined </td></tr>
</table>
</blockquote>

<p>
<code>not4(not4(a)) = a</code>. Negation is not difference: <code>a &lt;&gt; b</code> does not imply
<code>a == not4(b)</code> (CRML specification, section 3.2).
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the fourth value Undefined (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end not4;

  function and4All
    "4-valued logic 'and' over a Property vector (the empty vector gives Undefined, the neutral element)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property p[:] "Property vector";
    output Property result "= p[1] and4 p[2] and4 ... and4 p[size(p,1)]; Undefined for the empty vector";
  algorithm
    result :=Property.Undefined;
    for i in 1:size(p,1) loop
       result :=and4(result, p[i]);
    end for;
    annotation(Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
result = <b>and4All</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
The four-valued <a href=\"modelica://Requirements.LogicalFunctions.and4\">and4</a> folded over
the elements of Property vector p, seeded with Undefined, the neutral element: the result is
Violated if at least one element is Violated; else Undecided if at least one element is
Undecided; else Satisfied if at least one element is Satisfied; else Undefined (every element
Undefined, or the empty vector). Elements that are Undefined (not applicable: the component's
requirement was outside its scope, or the component is absent) do not affect the result, which
is what a requirement quantified over a set of components needs. Supersedes
<a href=\"modelica://Requirements.LogicalFunctions.forall3\">forall3</a>.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the fourth value Undefined (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end and4All;

  function or4All
    "4-valued logic 'or' over a Property vector (the empty vector gives Undefined, the neutral element)"
    extends Requirements.Interfaces.PropertyFunction;
    import Requirements.Types.Property;
    input Property p[:] "Property vector";
    output Property result "= p[1] or4 p[2] or4 ... or4 p[size(p,1)]; Undefined for the empty vector";
  algorithm
    result :=Property.Undefined;
    for i in 1:size(p,1) loop
       result :=or4(result, p[i]);
    end for;
    annotation(Documentation(info="<html>

<h4>Syntax</h4>

<blockquote><p>
result = <b>or4All</b>(p);
</p></blockquote>

<h4>Description</h4>
<p>
The four-valued <a href=\"modelica://Requirements.LogicalFunctions.or4\">or4</a> folded over the
elements of Property vector p, seeded with Undefined, the neutral element: the result is
Satisfied if at least one element is Satisfied; else Undecided if at least one element is
Undecided; else Violated if at least one element is Violated; else Undefined (every element
Undefined, or the empty vector). Elements that are Undefined do not affect the result.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the fourth value Undefined (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end or4All;

  function marginAnd
    "Margin of a conjunction: the minimum of the margins whose property is applicable (not Undefined)"
    extends Modelica.Icons.Function;
    import Requirements.Types.Property;
    input Real m[:] "Margins";
    input Property p[size(m,1)] "The properties the margins belong to";
    output Real result "min of m[i] over i with p[i] <> Undefined; 0 when no element is applicable";
  protected
    Boolean any = false "= true, once an applicable element has been found";
  algorithm
    result := 0;
    for i in 1:size(m,1) loop
      if p[i] <> Property.Undefined then
        result := if any then min(result, m[i]) else m[i];
        any := true;
      end if;
    end for;
    annotation(Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
result = <b>marginAnd</b>(m, p);
</p></blockquote>
<h4>Description</h4>
<p>
The margin of <code>and4All(p)</code>: the minimum of the margins m[i] over the elements whose property p[i] is applicable (not Undefined) -- conjunction is the minimum in the robustness semantics, and an inapplicable element drops out of the combination as it does in <a href=\"modelica://Requirements.LogicalFunctions.and4All\">and4All</a>.
When no element is applicable the result is 0 (the combined property is Undefined then, and a consumer
masks the margin with it); no NaN is produced.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the margin outputs (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end marginAnd;

  function marginOr
    "Margin of a disjunction: the maximum of the margins whose property is applicable (not Undefined)"
    extends Modelica.Icons.Function;
    import Requirements.Types.Property;
    input Real m[:] "Margins";
    input Property p[size(m,1)] "The properties the margins belong to";
    output Real result "max of m[i] over i with p[i] <> Undefined; 0 when no element is applicable";
  protected
    Boolean any = false "= true, once an applicable element has been found";
  algorithm
    result := 0;
    for i in 1:size(m,1) loop
      if p[i] <> Property.Undefined then
        result := if any then max(result, m[i]) else m[i];
        any := true;
      end if;
    end for;
    annotation(Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
result = <b>marginOr</b>(m, p);
</p></blockquote>
<h4>Description</h4>
<p>
The margin of <code>or4All(p)</code>: the maximum of the margins m[i] over the elements whose property p[i] is applicable (not Undefined) -- disjunction is the maximum in the robustness semantics; see <a href=\"modelica://Requirements.LogicalFunctions.marginAnd\">marginAnd</a>.
When no element is applicable the result is 0 (the combined property is Undefined then, and a consumer
masks the margin with it); no NaN is produced.
</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Sept. 15, 2026 </td>
    <td valign=\"top\"> Added with the margin outputs (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end marginOr;

  function bandAnd
    "Uncertainty band of a conjunction: could and4All(p) flip inside the uncertainty intervals of its elements?"
    extends Modelica.Icons.Function;
    import Requirements.Types.Property;
    input Boolean b[:] "The bands of the elements (inBand of their check blocks)";
    input Property p[size(b,1)] "The properties the bands belong to";
    output Boolean result "Violated: no element certainly violated; Satisfied: some element in band; else false";
  protected
    Property a = Requirements.LogicalFunctions.and4All(p) "Combined property of the conjunction";
  algorithm
    result := false;
    if a == Property.Violated then
      result := true;
      for i in 1:size(b,1) loop
        if p[i] == Property.Violated and not b[i] then
          result := false;
        end if;
      end for;
    elseif a == Property.Satisfied then
      for i in 1:size(b,1) loop
        if p[i] == Property.Satisfied and b[i] then
          result := true;
        end if;
      end for;
    end if;
    annotation(Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
result = <b>bandAnd</b>(b, p);
</p></blockquote>
<h4>Description</h4>
<p>
The uncertainty band of <a href=\"modelica://Requirements.LogicalFunctions.and4All\">and4All</a>(p), from the bands
b[i] of its elements (output inBand of a check block with
<a href=\"modelica://Requirements.Interfaces.PartialUncertaintyBand\">useUncertainty</a> = true; false for an element
without an uncertainty). A violated conjunction could flip only if every violated element could, so it is in band
when no violated element is certainly violated (outside its band); a satisfied conjunction could flip as soon as
one of its satisfied elements could, so it is in band when some satisfied element is. Otherwise (Undecided,
Undefined) the result is false. This is sharper than &quot;some element in band&quot; in one case only: a certain
violation beside an in-band element is certain.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Nov. 29, 2026 </td>
    <td valign=\"top\"> Added with the uncertainty band, version 0.19.0 (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end bandAnd;

  function bandOr
    "Uncertainty band of a disjunction: could or4All(p) flip inside the uncertainty intervals of its elements?"
    extends Modelica.Icons.Function;
    import Requirements.Types.Property;
    input Boolean b[:] "The bands of the elements (inBand of their check blocks)";
    input Property p[size(b,1)] "The properties the bands belong to";
    output Boolean result "Satisfied: no element certainly satisfied; Violated: some element in band; else false";
  protected
    Property a = Requirements.LogicalFunctions.or4All(p) "Combined property of the disjunction";
  algorithm
    result := false;
    if a == Property.Satisfied then
      result := true;
      for i in 1:size(b,1) loop
        if p[i] == Property.Satisfied and not b[i] then
          result := false;
        end if;
      end for;
    elseif a == Property.Violated then
      for i in 1:size(b,1) loop
        if p[i] == Property.Violated and b[i] then
          result := true;
        end if;
      end for;
    end if;
    annotation(Documentation(info="<html>
<h4>Syntax</h4>
<blockquote><p>
result = <b>bandOr</b>(b, p);
</p></blockquote>
<h4>Description</h4>
<p>
The uncertainty band of <a href=\"modelica://Requirements.LogicalFunctions.or4All\">or4All</a>(p), the dual of
<a href=\"modelica://Requirements.LogicalFunctions.bandAnd\">bandAnd</a>: a satisfied disjunction is in band when no
satisfied element is certainly satisfied; a violated one when some violated element is in band.
</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>", revisions="<html>
<table border=1 cellspacing=0 cellpadding=2>
<tr><th>Date</th> <th align=\"left\">Description</th></tr>
<tr><td valign=\"top\"> Nov. 29, 2026 </td>
    <td valign=\"top\"> Added with the uncertainty band, version 0.19.0 (H. Tummescheit, Model Based Innovation LLC)</td></tr>
</table>
</html>"));
  end bandOr;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,
            -100},{100,100}}),
                   graphics={
                          Line(
          points={{-86,-12},{-50,-12},{-50,32},{48,32},{48,-12},{88,-12}},
          color={135,135,135})}),           Documentation(info="<html>
<p>
Sublibrary LogicalFunctions contains operators without memory, implemented as Modelica functions. 
The input arguments of these functions have 2-valued logic type (Boolean) or, for the
four-valued operators <code>and4</code>, <code>or4</code>, <code>not4</code>, <code>and4All</code>,
<code>or4All</code> and the <code>card*</code> counts, 4-valued logic type.
The output arguments of these functions have 2-valued or 4-valued logic type
(Boolean or <a href=\"modelica://Requirements.Types.Property\">Property</a>).
The provided operators reason about their input arguments based on Boolean algebra, or,
for Property values, on the four-valued ETL algebra described at
<a href=\"modelica://Requirements.Types.Property\">Property</a> (which is not a Boolean algebra:
absorption and distributivity fail, so Property expressions are never simplified).
The icon of a function depends on the the type of its output argument
(whether it is Boolean or <a href=\"modelica://Requirements.Types.Property\">Property</a>).
</p>
</html>"),
__CMP_Evidence(schema = "0.3", updated = "2026-12-31T06:47:28Z",
      semanticHash = "bbfbad21c0e21857e27e3f436f12227ae6c4c062b714bacf103924536f3ef5a5",
      effects = {
        __CMP_Effect(id = "logic-functions.and4", provides = {"and4"},
          covers = {"and4"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.and4/definition",
            referent = "published-analytical",
            statement = "and4 equals the published four-valued conjunction for all 16 pairs",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.And4.Table")}),
        __CMP_Effect(id = "logic-functions.and4-all", provides = {"and4All"},
          covers = {"and4All"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.and4-all/definition",
            referent = "published-analytical",
            statement = "and4All equals the fold of the published conjunction, Undefined for the empty vector",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.And4All.Table")}),
        __CMP_Effect(id = "logic-functions.or4", provides = {"or4"},
          covers = {"or4"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.or4/definition",
            referent = "published-analytical",
            statement = "or4 equals the published four-valued disjunction for all 16 pairs",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Or4.Table")}),
        __CMP_Effect(id = "logic-functions.or4-all", provides = {"or4All"},
          covers = {"or4All"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.or4-all/definition",
            referent = "published-analytical",
            statement = "or4All equals the fold of the published disjunction, Undefined for the empty vector",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Or4All.Table")}),
        __CMP_Effect(id = "logic-functions.not4", provides = {"not4"},
          covers = {"not4"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.not4/definition",
            referent = "published-analytical",
            statement = "not4 equals the published four-valued negation for all 4 values",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Not4.Table")}),
        __CMP_Effect(id = "logic-functions.forall3", provides = {"forall3"},
          covers = {"forall3"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.forall3/definition",
            referent = "published-analytical",
            statement = "forall3 equals the published conjunction, Undecided for the empty vector as documented",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Forall3.Table")}),
        __CMP_Effect(id = "logic-functions.conversions", provides = {"PropertyToInteger",
          "IntegerToProperty",
          "BooleanToProperty",
          "PropertyToBoolean"},
          covers = {"PropertyToInteger",
            "IntegerToProperty",
            "BooleanToProperty",
            "PropertyToBoolean"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.conversions/definition",
            referent = "closed-form",
            statement = "The conversions follow the documented codes, PropertyToBoolean with both options for Undecided and Undefined",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Conversions.Table")}),
        __CMP_Effect(id = "logic-functions.during", provides = {"during",
          "during3"},
          covers = {"during",
            "during3"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.during/definition",
            referent = "closed-form",
            statement = "during and during3 equal their documented truth tables",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.During.Table")}),
        __CMP_Effect(id = "logic-functions.boolean-vectors", provides = {"card",
          "exists",
          "forall",
          "oneTrue",
          "first",
          "last",
          "implies"},
          covers = {"card",
            "exists",
            "forall",
            "oneTrue",
            "first",
            "last",
            "implies"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.boolean-vectors/definition",
            referent = "closed-form",
            statement = "The Boolean vector functions equal their truth tables; for the empty vector card = 0, exists = false, forall = true",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.BooleanVectors.Table")}),
        __CMP_Effect(id = "logic-functions.property-counts", provides = {"cardViolated",
          "cardUndecided",
          "cardSatisfied",
          "cardUndefined"},
          covers = {"cardViolated",
            "cardUndecided",
            "cardSatisfied",
            "cardUndefined"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.property-counts/definition",
            referent = "closed-form",
            statement = "The four counts equal the number of elements with that value",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.PropertyCounts.Table")}),
        __CMP_Effect(id = "logic-functions.margins", provides = {"marginAnd",
          "marginOr"},
          covers = {"marginAnd",
            "marginOr"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.margins/definition",
            referent = "closed-form",
            statement = "marginAnd and marginOr equal the least and the greatest margin of the elements that are not Undefined, 0 without one",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Margins.Table")}),
        __CMP_Effect(id = "logic-functions.bands", provides = {"bandAnd",
          "bandOr"},
          covers = {"bandAnd",
            "bandOr"},
          domain = "the documented parameter ranges; verified at the values named in each claim",
          claims = {
          __CMP_Claim(id = "logic-functions.bands/definition",
            referent = "closed-form",
            statement = "bandAnd and bandOr follow the documented rule: a conjunction that is Violated is in band when no violated element is certain, one that is Satisfied when some satisfied element is in band; the disjunction likewise",
            tolerance = "exact; margins 1e-6 absolute, checked in every establishing test",
            domain = "as run: arguments = every value, or every combination, listed in the test",
            evidence = "report sec 3.1; Testing.LogicalFunctions.Bands.Table")})}));
end LogicalFunctions;
