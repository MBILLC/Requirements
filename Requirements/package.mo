within ;
package Requirements "Requirements (Version 0.23.1) - Defining requirements formally and checking them when simulating"
  extends Modelica.Icons.Package;

  annotation (preferredView="info",
  uses(Modelica(version="4.1.0")),
version="0.23.1",
versionDate="2026-12-17",
dateModified = "2026-11-19",
conversion(noneFromVersion="0.22.0", noneFromVersion="0.23.0", from(version={"0.7.1", "0.8.0", "0.9.0", "0.9.1", "0.10.0", "0.11.0", "0.11.1", "0.12.0", "0.12.1", "0.13.0", "0.13.1", "0.13.2", "0.14.0", "0.15.0", "0.16.0", "0.17.0", "0.18.0", "0.18.1", "0.19.0", "0.20.0", "0.20.1", "0.20.2", "0.21.0", "0.21.1"}, script="modelica://Requirements/Resources/Scripts/Conversion/ConvertFromRequirements_0.21.1.mos")),
revisionId="$Id:: package.mo 9390 2016-06-21 06:35:11Z #$",
Documentation(info="<html>
<p>
Library <b>Requirements</b> is a Modelica package
to formally define requirements and checking them automatically
when a model is simulated. An overview of this library is given in the publication
<a href=\"modelica://Requirements/Resources/Documentation/ecp15118625.pdf\">Formal Requirements Modeling for Simulation-Based Verification</a>
</p>

<p>
In order to define properties and requirements mostly a 2-valued logic is used.
There are some functions and blocks based on 4-valued logic using type
<a href=\"modelica://Requirements.Types.Property\">Property</a>
(Violated, Undecided, Satisfied, Undefined; since version 0.8.0, with the extended temporal
logic of EDF's ReqSysPro / CRML), especially
block <a href=\"modelica://Requirements.Verify.Requirement\">Requirement</a>.
Furthermore, there are cast-operators to map 2-valued to 4-valued logic and vice versa.
4-valued logic is used to define (a) if a property is not applicable (Undefined: only relevant
in a certain situation, and outside it), (b) if a property is applicable but not yet decided
(Undecided) and (c) if a requirement was not tested in a simulation run. The four values
combine with <code>and4</code> / <code>or4</code> / <code>not4</code>, where Undefined is the
neutral element; the algebra is not a lattice and Property expressions are never simplified.
</p>

<p>
In this package the standard convention is used that names of
memory-less operators (implemented as Modelica functions)
start with lower-case letters and names of operators
with memory (implemented as Modelica blocks) start with
upper-case letters.
</p>

<p>
This package uses basically Modelica 3.6 language elements and requires at least version 4.0.0 of
the Modelica Standard Library.
Additionally, the Modelica extension is used in some examples (but not outside of examples) to
pass a model instance as argument to a function (and the function argument is a record).
This feature is used to associate requirements in a reasonably convenient way with
behavioral models. This approach is currently under discussion at the Modelica Association.
Most likely a slightly different concept will be introduced in the next release of the
Modelica language by providing the cast of a model to a record. Once this is clear and
prototypes are available in Modelica tools, this new concept will be used in this library.
Earlier versions of this library contained also examples utilizing
the proposed new Modelica language element to \"call a block as a function\". These examples had been
removed from this version.
</p>

<p>
The current version of the library uses a buffer for the implementation of
sliding windows (<a href=\"modelica://Requirements.Internal.SlidingWindow\">Internal.SlidingWindow</a>).
The size of this buffer is fixed to 20 (constant nBuffer in package SlidingWindow).
If the buffer is too small for a requirement from package
<a href=\"modelica://Requirements.ChecksInSlidingWindow\">ChecksInSlidingWindow</a>,
then a warning is printed.
The result of the requirement verification might then not be correct.
</p>

<p>
<b>This package is not yet finalized. Continuous improvements are planned. The improved library (with improved implementations
of models and new functionality) should be backwards compatible to this version, but
it is not guaranteed. If non-backwards compatible changes are introduced, most likely
automatic conversions will not be provided.</b>.
</p>

<p>
<i>This Modelica package is <u>free</u> software and
the use is completely at <u>your own risk</u>;
it can be redistributed and/or modified under the terms of the
3-Clause BSD license, see the license conditions (including the
disclaimer of warranty) at
<a href=\"https://github.com/modelica-3rdparty/Modelica_Requirements/blob/master/LICENSE\">
https://github.com/modelica-3rdparty/Modelica_Requirements/blob/master/LICENSE</a>.</i>
</p>


<p>
<b>Copyright &copy; 2014-2016, DLR, Dassault Aviation and UNICAL</b>
</p>
</html>"));
end Requirements;
