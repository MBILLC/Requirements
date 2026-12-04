within Requirements;
package Units "Type definitions of non-SI units and conversion functions, for the units Modelica.Units lacks"
  import SI = Modelica.Units.SI;
  extends Modelica.Icons.Package;

  package NonSI "Type definitions of non-SI units (the ones Modelica.Units.NonSI does not define)"
    extends Modelica.Icons.Package;

    type Time_ms = Real (final quantity="Time", final unit="ms") "Time in milliseconds";
    type Length_mm = Real (final quantity="Length", final unit="mm") "Length in millimetres";
    type Length_cm = Real (final quantity="Length", final unit="cm") "Length in centimetres";
    type Length_km = Real (final quantity="Length", final unit="km") "Length in kilometres";
    type Length_ft = Real (final quantity="Length", final unit="ft") "Length in feet";
    type Length_kft = Real (final quantity="Length", final unit="kft") "Length in thousands of feet (flight levels, cabin and aircraft altitudes)";
    type Mass_g = Real (final quantity="Mass", final unit="g") "Mass in grams";
    type MassFlowRate_kgpmin = Real (final quantity="MassFlowRate", final unit="kg/min") "Mass flow rate in kilograms per minute";
    type Velocity_ftps = Real (final quantity="Velocity", final unit="ft/s") "Velocity in feet per second";
    type Velocity_ftpmin = Real (final quantity="Velocity", final unit="ft/min") "Velocity in feet per minute (rates of climb)";
    type Pressure_kPa = Real (final quantity="Pressure", final unit="kPa") "Pressure in kilopascals";
    type Pressure_MPa = Real (final quantity="Pressure", final unit="MPa") "Pressure (or stress) in megapascals";
    type Pressure_mbar = Real (final quantity="Pressure", final unit="mbar") "Pressure in millibars";
    type Power_kW = Real (final quantity="Power", final unit="kW") "Power in kilowatts";
    type Energy_kJ = Real (final quantity="Energy", final unit="kJ") "Energy in kilojoules";
    type AngularVelocity_degps = Real (final quantity="AngularVelocity", final unit="deg/s") "Angular velocity in degrees per second";
    type AngularAcceleration_degps2 = Real (final quantity="AngularAcceleration", final unit="deg/s2") "Angular acceleration in degrees per second squared";
    type VolumeFlowRate_lpmin = Real (final quantity="VolumeFlowRate", final unit="l/min") "Volume flow rate in litres per minute (pumps, coolant loops)";
    type VolumeFlowRate_m3ph = Real (final quantity="VolumeFlowRate", final unit="m3/h") "Volume flow rate in cubic metres per hour (pumps, HVAC)";
    type SpecificEnergy_kJpkg = Real (final quantity="SpecificEnergy", final unit="kJ/kg") "Specific energy (a specific enthalpy) in kilojoules per kilogram";
    type MassFraction_gpkg = Real (final quantity="MassFraction", final unit="g/kg") "Mass fraction in grams per kilogram (humidity ratios)";
    type Inductance_mH = Real (final quantity="Inductance", final unit="mH") "Inductance in millihenries";
    type Inductance_uH = Real (final quantity="Inductance", final unit="uH") "Inductance in microhenries";
    type MagneticFlux_mWb = Real (final quantity="MagneticFlux", final unit="mWb") "Magnetic flux in milliwebers";
    type Resistance_kOhm = Real (final quantity="Resistance", final unit="kOhm") "Resistance in kilohms";
    type Resistance_MOhm = Real (final quantity="Resistance", final unit="MOhm") "Resistance in megohms (insulation resistances)";
    type Resistance_mOhm = Real (final quantity="Resistance", final unit="mOhm") "Resistance in milliohms (contact and shunt resistances)";
    type Capacitance_uF = Real (final quantity="Capacitance", final unit="uF") "Capacitance in microfarads";
    type Capacitance_nF = Real (final quantity="Capacitance", final unit="nF") "Capacitance in nanofarads";
    type Capacitance_pF = Real (final quantity="Capacitance", final unit="pF") "Capacitance in picofarads";
    type ApparentPower_kVA = Real (final quantity="Power", final unit="kV.A") "Apparent power in kilovolt-amperes";
    type ReactivePower_kvar = Real (final quantity="Power", final unit="kvar") "Reactive power in kilovars";
    type SpecificHeatCapacity_kJpkgK = Real (final quantity="SpecificHeatCapacity", final unit="kJ/(kg.K)") "Specific heat capacity in kilojoules per kilogram kelvin";
    type Density_gpcm3 = Real (final quantity="Density", final unit="g/cm3") "Density in grams per cubic centimetre";
    type DynamicViscosity_mPas = Real (final quantity="DynamicViscosity", final unit="mPa.s") "Dynamic viscosity in millipascal seconds (centipoise)";
    type Area_cm2 = Real (final quantity="Area", final unit="cm2") "Area in square centimetres";
    type Area_mm2 = Real (final quantity="Area", final unit="mm2") "Area in square millimetres";
    type MagneticFluxDensity_mT = Real (final quantity="MagneticFluxDensity", final unit="mT") "Magnetic flux density in millitesla";
    type PressureSlope_barps = Real (final quantity="PressureSlope", final unit="bar/s") "Pressure slope in bars per second";
    type Percent = Real (final quantity="Dimensionless", final unit="%") "A ratio in percent (a mass imbalance, an efficiency, a fraction of a range)";

    annotation (Documentation(info="<html>
<p>Type definitions of non-SI units in the manner of <a href=\"modelica://Modelica.Units.NonSI\">Modelica.Units.NonSI</a>, for the units that package does not define and that requirements written in engineering practice use (feet and thousands of feet for altitudes, kg/min for air flows, kPa and mbar for cabin pressures, milliseconds, kilowatts, ratios in percent), and the display units of the quantities the MSL's connectors carry (deg/s, l/min and m3/h, kJ/kg, g/kg, mH and uH, mWb) and of the quantities of its components (kOhm, MOhm and mOhm, uF, nF and pF, kV.A, kvar, kJ/(kg.K), g/cm3, mPa.s, cm2 and mm2, mT, bar/s). The corresponding conversion functions are in <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. A quantity that <code>Modelica.Units.NonSI</code> already defines (degC, bar, rpm, km/h, min, h, ...) is not repeated here.</p>
<p><b>Organisation.</b> Every type is a <code>Real</code> with a final <code>quantity</code> (the physical quantity, named as in the SI types) and a final <code>unit</code> in the non-SI unit. The name is <code>&lt;Quantity&gt;_&lt;unit&gt;</code>, with the unit spelled out in ASCII: <code>p</code> for \"per\" (<code>MassFlowRate_kgpmin</code> is kg/min), <code>u</code> for micro (<code>Inductance_uH</code>), a trailing number for a power (<code>Area_cm2</code>, <code>AngularAcceleration_degps2</code>); the description string of each type names the unit and, where it helps, the engineering use.</p>
<p><b>Use.</b> Declare a parameter or a variable that holds a value in a non-SI unit with one of these types, for example <code>parameter Requirements.Units.NonSI.Length_kft h_max = 8 \"Maximum cabin altitude\"</code>, and convert it to SI with the matching <code>from_&lt;unit&gt;</code> function before it meets an SI signal; a variable of the model is converted with <code>to_&lt;unit&gt;</code>. Since the unit attribute is final, a tool that checks units can detect a value in one of these types that is equated with an SI variable without conversion. To show an SI variable in one of these units, a <code>displayUnit</code> suffices; the types are for values that are <em>stored</em> in the non-SI unit (a requirement's limit as written, a column of a measured file, a plant model that computes in that unit).</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end NonSI;

  package Conversions "Conversion functions to/from the non-SI units of Requirements.Units.NonSI"
    extends Modelica.Icons.Package;

    function to_ms "Convert from second to millisecond"
      extends Modelica.Units.Icons.Conversion;
      input SI.Time s "Value in second";
      output NonSI.Time_ms ms "Value in millisecond";
    algorithm
      ms := s*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from second to millisecond: <code>ms := s*1000</code>. The input <code>s</code> is the value in second (type <a href=\"modelica://Modelica.Units.SI.Time\">Modelica.Units.SI.Time</a>), the output <code>ms</code> the value in millisecond (type <a href=\"modelica://Requirements.Units.NonSI.Time_ms\">NonSI.Time_ms</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_ms\">from_ms</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_ms(from_ms(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_ms;

    function from_ms "Convert from millisecond to second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Time_ms ms "Value in millisecond";
      output SI.Time s "Value in second";
    algorithm
      s := ms/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from millisecond to second: <code>s := ms/1000</code>. The input <code>ms</code> is the value in millisecond (type <a href=\"modelica://Requirements.Units.NonSI.Time_ms\">NonSI.Time_ms</a>), the output <code>s</code> the value in second (type <a href=\"modelica://Modelica.Units.SI.Time\">Modelica.Units.SI.Time</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_ms\">to_ms</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_ms(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_ms(from_ms(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_ms;

    function to_mm "Convert from metre to millimetre"
      extends Modelica.Units.Icons.Conversion;
      input SI.Length m "Value in metre";
      output NonSI.Length_mm mm "Value in millimetre";
    algorithm
      mm := m*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre to millimetre: <code>mm := m*1000</code>. The input <code>m</code> is the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>), the output <code>mm</code> the value in millimetre (type <a href=\"modelica://Requirements.Units.NonSI.Length_mm\">NonSI.Length_mm</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mm\">from_mm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mm(from_mm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mm;

    function from_mm "Convert from millimetre to metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Length_mm mm "Value in millimetre";
      output SI.Length m "Value in metre";
    algorithm
      m := mm/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from millimetre to metre: <code>m := mm/1000</code>. The input <code>mm</code> is the value in millimetre (type <a href=\"modelica://Requirements.Units.NonSI.Length_mm\">NonSI.Length_mm</a>), the output <code>m</code> the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mm\">to_mm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mm(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mm(from_mm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mm;

    function to_cm "Convert from metre to centimetre"
      extends Modelica.Units.Icons.Conversion;
      input SI.Length m "Value in metre";
      output NonSI.Length_cm cm "Value in centimetre";
    algorithm
      cm := m*100;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre to centimetre: <code>cm := m*100</code>. The input <code>m</code> is the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>), the output <code>cm</code> the value in centimetre (type <a href=\"modelica://Requirements.Units.NonSI.Length_cm\">NonSI.Length_cm</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_cm\">from_cm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_cm(from_cm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_cm;

    function from_cm "Convert from centimetre to metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Length_cm cm "Value in centimetre";
      output SI.Length m "Value in metre";
    algorithm
      m := cm/100;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from centimetre to metre: <code>m := cm/100</code>. The input <code>cm</code> is the value in centimetre (type <a href=\"modelica://Requirements.Units.NonSI.Length_cm\">NonSI.Length_cm</a>), the output <code>m</code> the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_cm\">to_cm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_cm(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_cm(from_cm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_cm;

    function to_km "Convert from metre to kilometre"
      extends Modelica.Units.Icons.Conversion;
      input SI.Length m "Value in metre";
      output NonSI.Length_km km "Value in kilometre";
    algorithm
      km := m/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre to kilometre: <code>km := m/1000</code>. The input <code>m</code> is the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>), the output <code>km</code> the value in kilometre (type <a href=\"modelica://Requirements.Units.NonSI.Length_km\">NonSI.Length_km</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_km\">from_km</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_km(from_km(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_km;

    function from_km "Convert from kilometre to metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Length_km km "Value in kilometre";
      output SI.Length m "Value in metre";
    algorithm
      m := km*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilometre to metre: <code>m := km*1000</code>. The input <code>km</code> is the value in kilometre (type <a href=\"modelica://Requirements.Units.NonSI.Length_km\">NonSI.Length_km</a>), the output <code>m</code> the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_km\">to_km</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_km(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_km(from_km(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_km;

    function to_ft "Convert from metre to foot"
      extends Modelica.Units.Icons.Conversion;
      input SI.Length m "Value in metre";
      output NonSI.Length_ft ft "Value in foot";
    algorithm
      ft := m/0.3048;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre to foot: <code>ft := m/0.3048</code>. The input <code>m</code> is the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>), the output <code>ft</code> the value in foot (type <a href=\"modelica://Requirements.Units.NonSI.Length_ft\">NonSI.Length_ft</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_ft\">from_ft</a>.</p>
<p>The international foot, 0.3048 m exactly.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_ft(from_ft(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_ft;

    function from_ft "Convert from foot to metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Length_ft ft "Value in foot";
      output SI.Length m "Value in metre";
    algorithm
      m := ft*0.3048;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from foot to metre: <code>m := ft*0.3048</code>. The input <code>ft</code> is the value in foot (type <a href=\"modelica://Requirements.Units.NonSI.Length_ft\">NonSI.Length_ft</a>), the output <code>m</code> the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_ft\">to_ft</a>.</p>
<p>The international foot, 0.3048 m exactly.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_ft(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_ft(from_ft(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_ft;

    function to_kft "Convert from metre to thousands of feet"
      extends Modelica.Units.Icons.Conversion;
      input SI.Length m "Value in metre";
      output NonSI.Length_kft kft "Value in thousands of feet";
    algorithm
      kft := m/304.8;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre to thousands of feet: <code>kft := m/304.8</code>. The input <code>m</code> is the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>), the output <code>kft</code> the value in thousands of feet (type <a href=\"modelica://Requirements.Units.NonSI.Length_kft\">NonSI.Length_kft</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kft\">from_kft</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kft(from_kft(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kft;

    function from_kft "Convert from thousands of feet to metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Length_kft kft "Value in thousands of feet";
      output SI.Length m "Value in metre";
    algorithm
      m := kft*304.8;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from thousands of feet to metre: <code>m := kft*304.8</code>. The input <code>kft</code> is the value in thousands of feet (type <a href=\"modelica://Requirements.Units.NonSI.Length_kft\">NonSI.Length_kft</a>), the output <code>m</code> the value in metre (type <a href=\"modelica://Modelica.Units.SI.Length\">Modelica.Units.SI.Length</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kft\">to_kft</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kft(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kft(from_kft(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kft;

    function to_g "Convert from kilogram to gram"
      extends Modelica.Units.Icons.Conversion;
      input SI.Mass kg "Value in kilogram";
      output NonSI.Mass_g g "Value in gram";
    algorithm
      g := kg*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilogram to gram: <code>g := kg*1000</code>. The input <code>kg</code> is the value in kilogram (type <a href=\"modelica://Modelica.Units.SI.Mass\">Modelica.Units.SI.Mass</a>), the output <code>g</code> the value in gram (type <a href=\"modelica://Requirements.Units.NonSI.Mass_g\">NonSI.Mass_g</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_g\">from_g</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_g(from_g(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_g;

    function from_g "Convert from gram to kilogram"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Mass_g g "Value in gram";
      output SI.Mass kg "Value in kilogram";
    algorithm
      kg := g/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from gram to kilogram: <code>kg := g/1000</code>. The input <code>g</code> is the value in gram (type <a href=\"modelica://Requirements.Units.NonSI.Mass_g\">NonSI.Mass_g</a>), the output <code>kg</code> the value in kilogram (type <a href=\"modelica://Modelica.Units.SI.Mass\">Modelica.Units.SI.Mass</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_g\">to_g</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_g(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_g(from_g(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_g;

    function to_kgpmin "Convert from kilogram per second to kilogram per minute"
      extends Modelica.Units.Icons.Conversion;
      input SI.MassFlowRate kgps "Value in kilogram per second";
      output NonSI.MassFlowRate_kgpmin kgpmin "Value in kilogram per minute";
    algorithm
      kgpmin := kgps*60;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilogram per second to kilogram per minute: <code>kgpmin := kgps*60</code>. The input <code>kgps</code> is the value in kilogram per second (type <a href=\"modelica://Modelica.Units.SI.MassFlowRate\">Modelica.Units.SI.MassFlowRate</a>), the output <code>kgpmin</code> the value in kilogram per minute (type <a href=\"modelica://Requirements.Units.NonSI.MassFlowRate_kgpmin\">NonSI.MassFlowRate_kgpmin</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kgpmin\">from_kgpmin</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kgpmin(from_kgpmin(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kgpmin;

    function from_kgpmin "Convert from kilogram per minute to kilogram per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.MassFlowRate_kgpmin kgpmin "Value in kilogram per minute";
      output SI.MassFlowRate kgps "Value in kilogram per second";
    algorithm
      kgps := kgpmin/60;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilogram per minute to kilogram per second: <code>kgps := kgpmin/60</code>. The input <code>kgpmin</code> is the value in kilogram per minute (type <a href=\"modelica://Requirements.Units.NonSI.MassFlowRate_kgpmin\">NonSI.MassFlowRate_kgpmin</a>), the output <code>kgps</code> the value in kilogram per second (type <a href=\"modelica://Modelica.Units.SI.MassFlowRate\">Modelica.Units.SI.MassFlowRate</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kgpmin\">to_kgpmin</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kgpmin(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kgpmin(from_kgpmin(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kgpmin;

    function to_ftps "Convert from metre per second to foot per second"
      extends Modelica.Units.Icons.Conversion;
      input SI.Velocity mps "Value in metre per second";
      output NonSI.Velocity_ftps ftps "Value in foot per second";
    algorithm
      ftps := mps/0.3048;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre per second to foot per second: <code>ftps := mps/0.3048</code>. The input <code>mps</code> is the value in metre per second (type <a href=\"modelica://Modelica.Units.SI.Velocity\">Modelica.Units.SI.Velocity</a>), the output <code>ftps</code> the value in foot per second (type <a href=\"modelica://Requirements.Units.NonSI.Velocity_ftps\">NonSI.Velocity_ftps</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_ftps\">from_ftps</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_ftps(from_ftps(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_ftps;

    function from_ftps "Convert from foot per second to metre per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Velocity_ftps ftps "Value in foot per second";
      output SI.Velocity mps "Value in metre per second";
    algorithm
      mps := ftps*0.3048;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from foot per second to metre per second: <code>mps := ftps*0.3048</code>. The input <code>ftps</code> is the value in foot per second (type <a href=\"modelica://Requirements.Units.NonSI.Velocity_ftps\">NonSI.Velocity_ftps</a>), the output <code>mps</code> the value in metre per second (type <a href=\"modelica://Modelica.Units.SI.Velocity\">Modelica.Units.SI.Velocity</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_ftps\">to_ftps</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_ftps(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_ftps(from_ftps(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_ftps;

    function to_ftpmin "Convert from metre per second to foot per minute"
      extends Modelica.Units.Icons.Conversion;
      input SI.Velocity mps "Value in metre per second";
      output NonSI.Velocity_ftpmin ftpmin "Value in foot per minute";
    algorithm
      ftpmin := mps/0.00508;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from metre per second to foot per minute: <code>ftpmin := mps/0.00508</code>. The input <code>mps</code> is the value in metre per second (type <a href=\"modelica://Modelica.Units.SI.Velocity\">Modelica.Units.SI.Velocity</a>), the output <code>ftpmin</code> the value in foot per minute (type <a href=\"modelica://Requirements.Units.NonSI.Velocity_ftpmin\">NonSI.Velocity_ftpmin</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_ftpmin\">from_ftpmin</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_ftpmin(from_ftpmin(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_ftpmin;

    function from_ftpmin "Convert from foot per minute to metre per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Velocity_ftpmin ftpmin "Value in foot per minute";
      output SI.Velocity mps "Value in metre per second";
    algorithm
      mps := ftpmin*0.00508;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from foot per minute to metre per second: <code>mps := ftpmin*0.00508</code>. The input <code>ftpmin</code> is the value in foot per minute (type <a href=\"modelica://Requirements.Units.NonSI.Velocity_ftpmin\">NonSI.Velocity_ftpmin</a>), the output <code>mps</code> the value in metre per second (type <a href=\"modelica://Modelica.Units.SI.Velocity\">Modelica.Units.SI.Velocity</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_ftpmin\">to_ftpmin</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_ftpmin(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_ftpmin(from_ftpmin(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_ftpmin;

    function to_kPa "Convert from pascal to kilopascal"
      extends Modelica.Units.Icons.Conversion;
      input SI.Pressure Pa "Value in pascal";
      output NonSI.Pressure_kPa kPa "Value in kilopascal";
    algorithm
      kPa := Pa/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from pascal to kilopascal: <code>kPa := Pa/1000</code>. The input <code>Pa</code> is the value in pascal (type <a href=\"modelica://Modelica.Units.SI.Pressure\">Modelica.Units.SI.Pressure</a>), the output <code>kPa</code> the value in kilopascal (type <a href=\"modelica://Requirements.Units.NonSI.Pressure_kPa\">NonSI.Pressure_kPa</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kPa\">from_kPa</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kPa(from_kPa(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kPa;

    function from_kPa "Convert from kilopascal to pascal"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Pressure_kPa kPa "Value in kilopascal";
      output SI.Pressure Pa "Value in pascal";
    algorithm
      Pa := kPa*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilopascal to pascal: <code>Pa := kPa*1000</code>. The input <code>kPa</code> is the value in kilopascal (type <a href=\"modelica://Requirements.Units.NonSI.Pressure_kPa\">NonSI.Pressure_kPa</a>), the output <code>Pa</code> the value in pascal (type <a href=\"modelica://Modelica.Units.SI.Pressure\">Modelica.Units.SI.Pressure</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kPa\">to_kPa</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kPa(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kPa(from_kPa(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kPa;

    function to_MPa "Convert from pascal to megapascal"
      extends Modelica.Units.Icons.Conversion;
      input SI.Pressure Pa "Value in pascal";
      output NonSI.Pressure_MPa MPa "Value in megapascal";
    algorithm
      MPa := Pa/1000000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from pascal to megapascal: <code>MPa := Pa/1000000</code>. The input <code>Pa</code> is the value in pascal (type <a href=\"modelica://Modelica.Units.SI.Pressure\">Modelica.Units.SI.Pressure</a>), the output <code>MPa</code> the value in megapascal (type <a href=\"modelica://Requirements.Units.NonSI.Pressure_MPa\">NonSI.Pressure_MPa</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_MPa\">from_MPa</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_MPa(from_MPa(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_MPa;

    function from_MPa "Convert from megapascal to pascal"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Pressure_MPa MPa "Value in megapascal";
      output SI.Pressure Pa "Value in pascal";
    algorithm
      Pa := MPa*1000000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from megapascal to pascal: <code>Pa := MPa*1000000</code>. The input <code>MPa</code> is the value in megapascal (type <a href=\"modelica://Requirements.Units.NonSI.Pressure_MPa\">NonSI.Pressure_MPa</a>), the output <code>Pa</code> the value in pascal (type <a href=\"modelica://Modelica.Units.SI.Pressure\">Modelica.Units.SI.Pressure</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_MPa\">to_MPa</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_MPa(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_MPa(from_MPa(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_MPa;

    function to_mbar "Convert from pascal to millibar"
      extends Modelica.Units.Icons.Conversion;
      input SI.Pressure Pa "Value in pascal";
      output NonSI.Pressure_mbar mbar "Value in millibar";
    algorithm
      mbar := Pa/100;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from pascal to millibar: <code>mbar := Pa/100</code>. The input <code>Pa</code> is the value in pascal (type <a href=\"modelica://Modelica.Units.SI.Pressure\">Modelica.Units.SI.Pressure</a>), the output <code>mbar</code> the value in millibar (type <a href=\"modelica://Requirements.Units.NonSI.Pressure_mbar\">NonSI.Pressure_mbar</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mbar\">from_mbar</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mbar(from_mbar(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mbar;

    function from_mbar "Convert from millibar to pascal"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Pressure_mbar mbar "Value in millibar";
      output SI.Pressure Pa "Value in pascal";
    algorithm
      Pa := mbar*100;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from millibar to pascal: <code>Pa := mbar*100</code>. The input <code>mbar</code> is the value in millibar (type <a href=\"modelica://Requirements.Units.NonSI.Pressure_mbar\">NonSI.Pressure_mbar</a>), the output <code>Pa</code> the value in pascal (type <a href=\"modelica://Modelica.Units.SI.Pressure\">Modelica.Units.SI.Pressure</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mbar\">to_mbar</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mbar(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mbar(from_mbar(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mbar;

    function to_kW "Convert from watt to kilowatt"
      extends Modelica.Units.Icons.Conversion;
      input SI.Power W "Value in watt";
      output NonSI.Power_kW kW "Value in kilowatt";
    algorithm
      kW := W/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from watt to kilowatt: <code>kW := W/1000</code>. The input <code>W</code> is the value in watt (type <a href=\"modelica://Modelica.Units.SI.Power\">Modelica.Units.SI.Power</a>), the output <code>kW</code> the value in kilowatt (type <a href=\"modelica://Requirements.Units.NonSI.Power_kW\">NonSI.Power_kW</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kW\">from_kW</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kW(from_kW(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kW;

    function from_kW "Convert from kilowatt to watt"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Power_kW kW "Value in kilowatt";
      output SI.Power W "Value in watt";
    algorithm
      W := kW*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilowatt to watt: <code>W := kW*1000</code>. The input <code>kW</code> is the value in kilowatt (type <a href=\"modelica://Requirements.Units.NonSI.Power_kW\">NonSI.Power_kW</a>), the output <code>W</code> the value in watt (type <a href=\"modelica://Modelica.Units.SI.Power\">Modelica.Units.SI.Power</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kW\">to_kW</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kW(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kW(from_kW(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kW;

    function to_percent "Convert from a ratio (unit 1) to percent"
      extends Modelica.Units.Icons.Conversion;
      input Real r(unit="1") "Value as a ratio";
      output NonSI.Percent percent "Value in percent";
    algorithm
      percent := r*100;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from a ratio (unit 1) to percent: <code>percent := r*100</code>. The input <code>r</code> is a dimensionless ratio (type <code>Real(unit=\"1\")</code>), the output <code>percent</code> the same ratio in percent (type <a href=\"modelica://Requirements.Units.NonSI.Percent\">NonSI.Percent</a>), e.g. an efficiency of 0.92 becomes 92 %. The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_percent\">from_percent</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset; it is exact up to floating-point rounding and has no limits on the input (a ratio above 1 gives more than 100 %). The function is inlined. A check model uses it to give a ratio of the model in percent when the requirement states it so; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_percent(from_percent(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_percent;

    function from_percent "Convert from percent to a ratio (unit 1)"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Percent percent "Value in percent";
      output Real r(unit="1") "Value as a ratio";
    algorithm
      r := percent/100;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from percent to a ratio (unit 1): <code>r := percent/100</code>. The input <code>percent</code> is a ratio in percent (type <a href=\"modelica://Requirements.Units.NonSI.Percent\">NonSI.Percent</a>), the output <code>r</code> the same ratio as a dimensionless number (type <code>Real(unit=\"1\")</code>), e.g. 5 % becomes 0.05. The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_percent\">to_percent</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset; it is exact up to floating-point rounding and has no limits on the input (a ratio above 1 gives more than 100 %). The function is inlined. A check model uses it to write a limit of a requirement stated in percent, <code>from_percent(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_percent(from_percent(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_percent;

    function to_kJ "Convert from joule to kilojoule"
      extends Modelica.Units.Icons.Conversion;
      input SI.Energy J "Value in joule";
      output NonSI.Energy_kJ kJ "Value in kilojoule";
    algorithm
      kJ := J/1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from joule to kilojoule: <code>kJ := J/1000</code>. The input <code>J</code> is the value in joule (type <a href=\"modelica://Modelica.Units.SI.Energy\">Modelica.Units.SI.Energy</a>), the output <code>kJ</code> the value in kilojoule (type <a href=\"modelica://Requirements.Units.NonSI.Energy_kJ\">NonSI.Energy_kJ</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kJ\">from_kJ</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kJ(from_kJ(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kJ;

    function from_kJ "Convert from kilojoule to joule"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Energy_kJ kJ "Value in kilojoule";
      output SI.Energy J "Value in joule";
    algorithm
      J := kJ*1000;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilojoule to joule: <code>J := kJ*1000</code>. The input <code>kJ</code> is the value in kilojoule (type <a href=\"modelica://Requirements.Units.NonSI.Energy_kJ\">NonSI.Energy_kJ</a>), the output <code>J</code> the value in joule (type <a href=\"modelica://Modelica.Units.SI.Energy\">Modelica.Units.SI.Energy</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kJ\">to_kJ</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kJ(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kJ(from_kJ(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kJ;

    function to_degps "Convert from radian per second to degree per second"
      extends Modelica.Units.Icons.Conversion;
      input SI.AngularVelocity radps "Value in radian per second";
      output NonSI.AngularVelocity_degps degps "Value in degree per second";
    algorithm
      degps := (180/Modelica.Constants.pi)*radps;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from radian per second to degree per second: <code>degps := (180/Modelica.Constants.pi)*radps</code>. The input <code>radps</code> is the value in radian per second (type <a href=\"modelica://Modelica.Units.SI.AngularVelocity\">Modelica.Units.SI.AngularVelocity</a>), the output <code>degps</code> the value in degree per second (type <a href=\"modelica://Requirements.Units.NonSI.AngularVelocity_degps\">NonSI.AngularVelocity_degps</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_degps\">from_degps</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_degps(from_degps(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_degps;

    function from_degps "Convert from degree per second to radian per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.AngularVelocity_degps degps "Value in degree per second";
      output SI.AngularVelocity radps "Value in radian per second";
    algorithm
      radps := (Modelica.Constants.pi/180)*degps;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from degree per second to radian per second: <code>radps := (Modelica.Constants.pi/180)*degps</code>. The input <code>degps</code> is the value in degree per second (type <a href=\"modelica://Requirements.Units.NonSI.AngularVelocity_degps\">NonSI.AngularVelocity_degps</a>), the output <code>radps</code> the value in radian per second (type <a href=\"modelica://Modelica.Units.SI.AngularVelocity\">Modelica.Units.SI.AngularVelocity</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_degps\">to_degps</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_degps(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_degps(from_degps(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_degps;

    function to_degps2 "Convert from radian per second squared to degree per second squared"
      extends Modelica.Units.Icons.Conversion;
      input SI.AngularAcceleration radps2 "Value in radian per second squared";
      output NonSI.AngularAcceleration_degps2 degps2 "Value in degree per second squared";
    algorithm
      degps2 := (180/Modelica.Constants.pi)*radps2;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from radian per second squared to degree per second squared: <code>degps2 := (180/Modelica.Constants.pi)*radps2</code>. The input <code>radps2</code> is the value in radian per second squared (type <a href=\"modelica://Modelica.Units.SI.AngularAcceleration\">Modelica.Units.SI.AngularAcceleration</a>), the output <code>degps2</code> the value in degree per second squared (type <a href=\"modelica://Requirements.Units.NonSI.AngularAcceleration_degps2\">NonSI.AngularAcceleration_degps2</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_degps2\">from_degps2</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_degps2(from_degps2(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_degps2;

    function from_degps2 "Convert from degree per second squared to radian per second squared"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.AngularAcceleration_degps2 degps2 "Value in degree per second squared";
      output SI.AngularAcceleration radps2 "Value in radian per second squared";
    algorithm
      radps2 := (Modelica.Constants.pi/180)*degps2;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from degree per second squared to radian per second squared: <code>radps2 := (Modelica.Constants.pi/180)*degps2</code>. The input <code>degps2</code> is the value in degree per second squared (type <a href=\"modelica://Requirements.Units.NonSI.AngularAcceleration_degps2\">NonSI.AngularAcceleration_degps2</a>), the output <code>radps2</code> the value in radian per second squared (type <a href=\"modelica://Modelica.Units.SI.AngularAcceleration\">Modelica.Units.SI.AngularAcceleration</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_degps2\">to_degps2</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_degps2(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_degps2(from_degps2(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_degps2;

    function to_lpmin "Convert from cubic metre per second to litre per minute"
      extends Modelica.Units.Icons.Conversion;
      input SI.VolumeFlowRate m3ps "Value in cubic metre per second";
      output NonSI.VolumeFlowRate_lpmin lpmin "Value in litre per minute";
    algorithm
      lpmin := 60000*m3ps;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from cubic metre per second to litre per minute: <code>lpmin := 60000*m3ps</code>. The input <code>m3ps</code> is the value in cubic metre per second (type <a href=\"modelica://Modelica.Units.SI.VolumeFlowRate\">Modelica.Units.SI.VolumeFlowRate</a>), the output <code>lpmin</code> the value in litre per minute (type <a href=\"modelica://Requirements.Units.NonSI.VolumeFlowRate_lpmin\">NonSI.VolumeFlowRate_lpmin</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_lpmin\">from_lpmin</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_lpmin(from_lpmin(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_lpmin;

    function from_lpmin "Convert from litre per minute to cubic metre per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.VolumeFlowRate_lpmin lpmin "Value in litre per minute";
      output SI.VolumeFlowRate m3ps "Value in cubic metre per second";
    algorithm
      m3ps := (1/60000)*lpmin;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from litre per minute to cubic metre per second: <code>m3ps := (1/60000)*lpmin</code>. The input <code>lpmin</code> is the value in litre per minute (type <a href=\"modelica://Requirements.Units.NonSI.VolumeFlowRate_lpmin\">NonSI.VolumeFlowRate_lpmin</a>), the output <code>m3ps</code> the value in cubic metre per second (type <a href=\"modelica://Modelica.Units.SI.VolumeFlowRate\">Modelica.Units.SI.VolumeFlowRate</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_lpmin\">to_lpmin</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_lpmin(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_lpmin(from_lpmin(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_lpmin;

    function to_m3ph "Convert from cubic metre per second to cubic metre per hour"
      extends Modelica.Units.Icons.Conversion;
      input SI.VolumeFlowRate m3ps "Value in cubic metre per second";
      output NonSI.VolumeFlowRate_m3ph m3ph "Value in cubic metre per hour";
    algorithm
      m3ph := 3600*m3ps;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from cubic metre per second to cubic metre per hour: <code>m3ph := 3600*m3ps</code>. The input <code>m3ps</code> is the value in cubic metre per second (type <a href=\"modelica://Modelica.Units.SI.VolumeFlowRate\">Modelica.Units.SI.VolumeFlowRate</a>), the output <code>m3ph</code> the value in cubic metre per hour (type <a href=\"modelica://Requirements.Units.NonSI.VolumeFlowRate_m3ph\">NonSI.VolumeFlowRate_m3ph</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_m3ph\">from_m3ph</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_m3ph(from_m3ph(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_m3ph;

    function from_m3ph "Convert from cubic metre per hour to cubic metre per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.VolumeFlowRate_m3ph m3ph "Value in cubic metre per hour";
      output SI.VolumeFlowRate m3ps "Value in cubic metre per second";
    algorithm
      m3ps := (1/3600)*m3ph;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from cubic metre per hour to cubic metre per second: <code>m3ps := (1/3600)*m3ph</code>. The input <code>m3ph</code> is the value in cubic metre per hour (type <a href=\"modelica://Requirements.Units.NonSI.VolumeFlowRate_m3ph\">NonSI.VolumeFlowRate_m3ph</a>), the output <code>m3ps</code> the value in cubic metre per second (type <a href=\"modelica://Modelica.Units.SI.VolumeFlowRate\">Modelica.Units.SI.VolumeFlowRate</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_m3ph\">to_m3ph</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_m3ph(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_m3ph(from_m3ph(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_m3ph;

    function to_kJpkg "Convert from joule per kilogram to kilojoule per kilogram"
      extends Modelica.Units.Icons.Conversion;
      input SI.SpecificEnergy Jpkg "Value in joule per kilogram";
      output NonSI.SpecificEnergy_kJpkg kJpkg "Value in kilojoule per kilogram";
    algorithm
      kJpkg := (1/1000)*Jpkg;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from joule per kilogram to kilojoule per kilogram: <code>kJpkg := (1/1000)*Jpkg</code>. The input <code>Jpkg</code> is the value in joule per kilogram (type <a href=\"modelica://Modelica.Units.SI.SpecificEnergy\">Modelica.Units.SI.SpecificEnergy</a>), the output <code>kJpkg</code> the value in kilojoule per kilogram (type <a href=\"modelica://Requirements.Units.NonSI.SpecificEnergy_kJpkg\">NonSI.SpecificEnergy_kJpkg</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kJpkg\">from_kJpkg</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kJpkg(from_kJpkg(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kJpkg;

    function from_kJpkg "Convert from kilojoule per kilogram to joule per kilogram"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.SpecificEnergy_kJpkg kJpkg "Value in kilojoule per kilogram";
      output SI.SpecificEnergy Jpkg "Value in joule per kilogram";
    algorithm
      Jpkg := 1000*kJpkg;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilojoule per kilogram to joule per kilogram: <code>Jpkg := 1000*kJpkg</code>. The input <code>kJpkg</code> is the value in kilojoule per kilogram (type <a href=\"modelica://Requirements.Units.NonSI.SpecificEnergy_kJpkg\">NonSI.SpecificEnergy_kJpkg</a>), the output <code>Jpkg</code> the value in joule per kilogram (type <a href=\"modelica://Modelica.Units.SI.SpecificEnergy\">Modelica.Units.SI.SpecificEnergy</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kJpkg\">to_kJpkg</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kJpkg(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kJpkg(from_kJpkg(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kJpkg;

    function to_gpkg "Convert from kilogram per kilogram to gram per kilogram"
      extends Modelica.Units.Icons.Conversion;
      input Modelica.Media.Interfaces.Types.MassFraction kgpkg "Value in kilogram per kilogram";
      output NonSI.MassFraction_gpkg gpkg "Value in gram per kilogram";
    algorithm
      gpkg := 1000*kgpkg;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilogram per kilogram to gram per kilogram: <code>gpkg := 1000*kgpkg</code>. The input <code>kgpkg</code> is the value in kilogram per kilogram (type <a href=\"modelica://Modelica.Media.Interfaces.Types.MassFraction\">Modelica.Media.Interfaces.Types.MassFraction</a>), the output <code>gpkg</code> the value in gram per kilogram (type <a href=\"modelica://Requirements.Units.NonSI.MassFraction_gpkg\">NonSI.MassFraction_gpkg</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_gpkg\">from_gpkg</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_gpkg(from_gpkg(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_gpkg;

    function from_gpkg "Convert from gram per kilogram to kilogram per kilogram"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.MassFraction_gpkg gpkg "Value in gram per kilogram";
      output Modelica.Media.Interfaces.Types.MassFraction kgpkg "Value in kilogram per kilogram";
    algorithm
      kgpkg := (1/1000)*gpkg;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from gram per kilogram to kilogram per kilogram: <code>kgpkg := (1/1000)*gpkg</code>. The input <code>gpkg</code> is the value in gram per kilogram (type <a href=\"modelica://Requirements.Units.NonSI.MassFraction_gpkg\">NonSI.MassFraction_gpkg</a>), the output <code>kgpkg</code> the value in kilogram per kilogram (type <a href=\"modelica://Modelica.Media.Interfaces.Types.MassFraction\">Modelica.Media.Interfaces.Types.MassFraction</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_gpkg\">to_gpkg</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_gpkg(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_gpkg(from_gpkg(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_gpkg;

    function to_mH "Convert from henry to millihenry"
      extends Modelica.Units.Icons.Conversion;
      input SI.Inductance H "Value in henry";
      output NonSI.Inductance_mH mH "Value in millihenry";
    algorithm
      mH := 1000*H;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from henry to millihenry: <code>mH := 1000*H</code>. The input <code>H</code> is the value in henry (type <a href=\"modelica://Modelica.Units.SI.Inductance\">Modelica.Units.SI.Inductance</a>), the output <code>mH</code> the value in millihenry (type <a href=\"modelica://Requirements.Units.NonSI.Inductance_mH\">NonSI.Inductance_mH</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mH\">from_mH</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mH(from_mH(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mH;

    function from_mH "Convert from millihenry to henry"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Inductance_mH mH "Value in millihenry";
      output SI.Inductance H "Value in henry";
    algorithm
      H := (1/1000)*mH;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from millihenry to henry: <code>H := (1/1000)*mH</code>. The input <code>mH</code> is the value in millihenry (type <a href=\"modelica://Requirements.Units.NonSI.Inductance_mH\">NonSI.Inductance_mH</a>), the output <code>H</code> the value in henry (type <a href=\"modelica://Modelica.Units.SI.Inductance\">Modelica.Units.SI.Inductance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mH\">to_mH</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mH(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mH(from_mH(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mH;

    function to_uH "Convert from henry to microhenry"
      extends Modelica.Units.Icons.Conversion;
      input SI.Inductance H "Value in henry";
      output NonSI.Inductance_uH uH "Value in microhenry";
    algorithm
      uH := 1000000*H;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from henry to microhenry: <code>uH := 1000000*H</code>. The input <code>H</code> is the value in henry (type <a href=\"modelica://Modelica.Units.SI.Inductance\">Modelica.Units.SI.Inductance</a>), the output <code>uH</code> the value in microhenry (type <a href=\"modelica://Requirements.Units.NonSI.Inductance_uH\">NonSI.Inductance_uH</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_uH\">from_uH</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_uH(from_uH(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_uH;

    function from_uH "Convert from microhenry to henry"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Inductance_uH uH "Value in microhenry";
      output SI.Inductance H "Value in henry";
    algorithm
      H := (1/1000000)*uH;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from microhenry to henry: <code>H := (1/1000000)*uH</code>. The input <code>uH</code> is the value in microhenry (type <a href=\"modelica://Requirements.Units.NonSI.Inductance_uH\">NonSI.Inductance_uH</a>), the output <code>H</code> the value in henry (type <a href=\"modelica://Modelica.Units.SI.Inductance\">Modelica.Units.SI.Inductance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_uH\">to_uH</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_uH(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_uH(from_uH(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_uH;

    function to_mWb "Convert from weber to milliweber"
      extends Modelica.Units.Icons.Conversion;
      input SI.MagneticFlux Wb "Value in weber";
      output NonSI.MagneticFlux_mWb mWb "Value in milliweber";
    algorithm
      mWb := 1000*Wb;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from weber to milliweber: <code>mWb := 1000*Wb</code>. The input <code>Wb</code> is the value in weber (type <a href=\"modelica://Modelica.Units.SI.MagneticFlux\">Modelica.Units.SI.MagneticFlux</a>), the output <code>mWb</code> the value in milliweber (type <a href=\"modelica://Requirements.Units.NonSI.MagneticFlux_mWb\">NonSI.MagneticFlux_mWb</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mWb\">from_mWb</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mWb(from_mWb(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mWb;

    function from_mWb "Convert from milliweber to weber"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.MagneticFlux_mWb mWb "Value in milliweber";
      output SI.MagneticFlux Wb "Value in weber";
    algorithm
      Wb := (1/1000)*mWb;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from milliweber to weber: <code>Wb := (1/1000)*mWb</code>. The input <code>mWb</code> is the value in milliweber (type <a href=\"modelica://Requirements.Units.NonSI.MagneticFlux_mWb\">NonSI.MagneticFlux_mWb</a>), the output <code>Wb</code> the value in weber (type <a href=\"modelica://Modelica.Units.SI.MagneticFlux\">Modelica.Units.SI.MagneticFlux</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mWb\">to_mWb</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mWb(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mWb(from_mWb(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mWb;

    function to_kOhm "Convert from ohm to kilohm"
      extends Modelica.Units.Icons.Conversion;
      input SI.Resistance Ohm "Value in ohm";
      output NonSI.Resistance_kOhm kOhm "Value in kilohm";
    algorithm
      kOhm := (1/1000)*Ohm;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from ohm to kilohm: <code>kOhm := (1/1000)*Ohm</code>. The input <code>Ohm</code> is the value in ohm (type <a href=\"modelica://Modelica.Units.SI.Resistance\">Modelica.Units.SI.Resistance</a>), the output <code>kOhm</code> the value in kilohm (type <a href=\"modelica://Requirements.Units.NonSI.Resistance_kOhm\">NonSI.Resistance_kOhm</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kOhm\">from_kOhm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kOhm(from_kOhm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kOhm;

    function from_kOhm "Convert from kilohm to ohm"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Resistance_kOhm kOhm "Value in kilohm";
      output SI.Resistance Ohm "Value in ohm";
    algorithm
      Ohm := 1000*kOhm;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilohm to ohm: <code>Ohm := 1000*kOhm</code>. The input <code>kOhm</code> is the value in kilohm (type <a href=\"modelica://Requirements.Units.NonSI.Resistance_kOhm\">NonSI.Resistance_kOhm</a>), the output <code>Ohm</code> the value in ohm (type <a href=\"modelica://Modelica.Units.SI.Resistance\">Modelica.Units.SI.Resistance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kOhm\">to_kOhm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kOhm(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kOhm(from_kOhm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kOhm;

    function to_MOhm "Convert from ohm to megohm"
      extends Modelica.Units.Icons.Conversion;
      input SI.Resistance Ohm "Value in ohm";
      output NonSI.Resistance_MOhm MOhm "Value in megohm";
    algorithm
      MOhm := (1/1000000)*Ohm;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from ohm to megohm: <code>MOhm := (1/1000000)*Ohm</code>. The input <code>Ohm</code> is the value in ohm (type <a href=\"modelica://Modelica.Units.SI.Resistance\">Modelica.Units.SI.Resistance</a>), the output <code>MOhm</code> the value in megohm (type <a href=\"modelica://Requirements.Units.NonSI.Resistance_MOhm\">NonSI.Resistance_MOhm</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_MOhm\">from_MOhm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_MOhm(from_MOhm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_MOhm;

    function from_MOhm "Convert from megohm to ohm"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Resistance_MOhm MOhm "Value in megohm";
      output SI.Resistance Ohm "Value in ohm";
    algorithm
      Ohm := 1000000*MOhm;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from megohm to ohm: <code>Ohm := 1000000*MOhm</code>. The input <code>MOhm</code> is the value in megohm (type <a href=\"modelica://Requirements.Units.NonSI.Resistance_MOhm\">NonSI.Resistance_MOhm</a>), the output <code>Ohm</code> the value in ohm (type <a href=\"modelica://Modelica.Units.SI.Resistance\">Modelica.Units.SI.Resistance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_MOhm\">to_MOhm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_MOhm(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_MOhm(from_MOhm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_MOhm;

    function to_mOhm "Convert from ohm to milliohm"
      extends Modelica.Units.Icons.Conversion;
      input SI.Resistance Ohm "Value in ohm";
      output NonSI.Resistance_mOhm mOhm "Value in milliohm";
    algorithm
      mOhm := 1000*Ohm;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from ohm to milliohm: <code>mOhm := 1000*Ohm</code>. The input <code>Ohm</code> is the value in ohm (type <a href=\"modelica://Modelica.Units.SI.Resistance\">Modelica.Units.SI.Resistance</a>), the output <code>mOhm</code> the value in milliohm (type <a href=\"modelica://Requirements.Units.NonSI.Resistance_mOhm\">NonSI.Resistance_mOhm</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mOhm\">from_mOhm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mOhm(from_mOhm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mOhm;

    function from_mOhm "Convert from milliohm to ohm"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Resistance_mOhm mOhm "Value in milliohm";
      output SI.Resistance Ohm "Value in ohm";
    algorithm
      Ohm := (1/1000)*mOhm;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from milliohm to ohm: <code>Ohm := (1/1000)*mOhm</code>. The input <code>mOhm</code> is the value in milliohm (type <a href=\"modelica://Requirements.Units.NonSI.Resistance_mOhm\">NonSI.Resistance_mOhm</a>), the output <code>Ohm</code> the value in ohm (type <a href=\"modelica://Modelica.Units.SI.Resistance\">Modelica.Units.SI.Resistance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mOhm\">to_mOhm</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mOhm(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mOhm(from_mOhm(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mOhm;

    function to_uF "Convert from farad to microfarad"
      extends Modelica.Units.Icons.Conversion;
      input SI.Capacitance F "Value in farad";
      output NonSI.Capacitance_uF uF "Value in microfarad";
    algorithm
      uF := 1000000*F;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from farad to microfarad: <code>uF := 1000000*F</code>. The input <code>F</code> is the value in farad (type <a href=\"modelica://Modelica.Units.SI.Capacitance\">Modelica.Units.SI.Capacitance</a>), the output <code>uF</code> the value in microfarad (type <a href=\"modelica://Requirements.Units.NonSI.Capacitance_uF\">NonSI.Capacitance_uF</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_uF\">from_uF</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_uF(from_uF(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_uF;

    function from_uF "Convert from microfarad to farad"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Capacitance_uF uF "Value in microfarad";
      output SI.Capacitance F "Value in farad";
    algorithm
      F := (1/1000000)*uF;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from microfarad to farad: <code>F := (1/1000000)*uF</code>. The input <code>uF</code> is the value in microfarad (type <a href=\"modelica://Requirements.Units.NonSI.Capacitance_uF\">NonSI.Capacitance_uF</a>), the output <code>F</code> the value in farad (type <a href=\"modelica://Modelica.Units.SI.Capacitance\">Modelica.Units.SI.Capacitance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_uF\">to_uF</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_uF(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_uF(from_uF(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_uF;

    function to_nF "Convert from farad to nanofarad"
      extends Modelica.Units.Icons.Conversion;
      input SI.Capacitance F "Value in farad";
      output NonSI.Capacitance_nF nF "Value in nanofarad";
    algorithm
      nF := 1000000000*F;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from farad to nanofarad: <code>nF := 1000000000*F</code>. The input <code>F</code> is the value in farad (type <a href=\"modelica://Modelica.Units.SI.Capacitance\">Modelica.Units.SI.Capacitance</a>), the output <code>nF</code> the value in nanofarad (type <a href=\"modelica://Requirements.Units.NonSI.Capacitance_nF\">NonSI.Capacitance_nF</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_nF\">from_nF</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_nF(from_nF(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_nF;

    function from_nF "Convert from nanofarad to farad"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Capacitance_nF nF "Value in nanofarad";
      output SI.Capacitance F "Value in farad";
    algorithm
      F := (1/1000000000)*nF;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from nanofarad to farad: <code>F := (1/1000000000)*nF</code>. The input <code>nF</code> is the value in nanofarad (type <a href=\"modelica://Requirements.Units.NonSI.Capacitance_nF\">NonSI.Capacitance_nF</a>), the output <code>F</code> the value in farad (type <a href=\"modelica://Modelica.Units.SI.Capacitance\">Modelica.Units.SI.Capacitance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_nF\">to_nF</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_nF(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_nF(from_nF(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_nF;

    function to_pF "Convert from farad to picofarad"
      extends Modelica.Units.Icons.Conversion;
      input SI.Capacitance F "Value in farad";
      output NonSI.Capacitance_pF pF "Value in picofarad";
    algorithm
      pF := 1000000000000*F;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from farad to picofarad: <code>pF := 1000000000000*F</code>. The input <code>F</code> is the value in farad (type <a href=\"modelica://Modelica.Units.SI.Capacitance\">Modelica.Units.SI.Capacitance</a>), the output <code>pF</code> the value in picofarad (type <a href=\"modelica://Requirements.Units.NonSI.Capacitance_pF\">NonSI.Capacitance_pF</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_pF\">from_pF</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_pF(from_pF(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_pF;

    function from_pF "Convert from picofarad to farad"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Capacitance_pF pF "Value in picofarad";
      output SI.Capacitance F "Value in farad";
    algorithm
      F := (1/1000000000000)*pF;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from picofarad to farad: <code>F := (1/1000000000000)*pF</code>. The input <code>pF</code> is the value in picofarad (type <a href=\"modelica://Requirements.Units.NonSI.Capacitance_pF\">NonSI.Capacitance_pF</a>), the output <code>F</code> the value in farad (type <a href=\"modelica://Modelica.Units.SI.Capacitance\">Modelica.Units.SI.Capacitance</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_pF\">to_pF</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_pF(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_pF(from_pF(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_pF;

    function to_kVA "Convert from volt-ampere to kilovolt-ampere"
      extends Modelica.Units.Icons.Conversion;
      input SI.ApparentPower VA "Value in volt-ampere";
      output NonSI.ApparentPower_kVA kVA "Value in kilovolt-ampere";
    algorithm
      kVA := (1/1000)*VA;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from volt-ampere to kilovolt-ampere: <code>kVA := (1/1000)*VA</code>. The input <code>VA</code> is the value in volt-ampere (type <a href=\"modelica://Modelica.Units.SI.ApparentPower\">Modelica.Units.SI.ApparentPower</a>), the output <code>kVA</code> the value in kilovolt-ampere (type <a href=\"modelica://Requirements.Units.NonSI.ApparentPower_kVA\">NonSI.ApparentPower_kVA</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kVA\">from_kVA</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kVA(from_kVA(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kVA;

    function from_kVA "Convert from kilovolt-ampere to volt-ampere"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.ApparentPower_kVA kVA "Value in kilovolt-ampere";
      output SI.ApparentPower VA "Value in volt-ampere";
    algorithm
      VA := 1000*kVA;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilovolt-ampere to volt-ampere: <code>VA := 1000*kVA</code>. The input <code>kVA</code> is the value in kilovolt-ampere (type <a href=\"modelica://Requirements.Units.NonSI.ApparentPower_kVA\">NonSI.ApparentPower_kVA</a>), the output <code>VA</code> the value in volt-ampere (type <a href=\"modelica://Modelica.Units.SI.ApparentPower\">Modelica.Units.SI.ApparentPower</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kVA\">to_kVA</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kVA(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kVA(from_kVA(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kVA;

    function to_kvar "Convert from var to kilovar"
      extends Modelica.Units.Icons.Conversion;
      input SI.ReactivePower var "Value in var";
      output NonSI.ReactivePower_kvar kvar "Value in kilovar";
    algorithm
      kvar := (1/1000)*var;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from var to kilovar: <code>kvar := (1/1000)*var</code>. The input <code>var</code> is the value in var (type <a href=\"modelica://Modelica.Units.SI.ReactivePower\">Modelica.Units.SI.ReactivePower</a>), the output <code>kvar</code> the value in kilovar (type <a href=\"modelica://Requirements.Units.NonSI.ReactivePower_kvar\">NonSI.ReactivePower_kvar</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kvar\">from_kvar</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kvar(from_kvar(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kvar;

    function from_kvar "Convert from kilovar to var"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.ReactivePower_kvar kvar "Value in kilovar";
      output SI.ReactivePower var "Value in var";
    algorithm
      var := 1000*kvar;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilovar to var: <code>var := 1000*kvar</code>. The input <code>kvar</code> is the value in kilovar (type <a href=\"modelica://Requirements.Units.NonSI.ReactivePower_kvar\">NonSI.ReactivePower_kvar</a>), the output <code>var</code> the value in var (type <a href=\"modelica://Modelica.Units.SI.ReactivePower\">Modelica.Units.SI.ReactivePower</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kvar\">to_kvar</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kvar(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kvar(from_kvar(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kvar;

    function to_kJpkgK "Convert from joule per kilogram kelvin to kilojoule per kilogram kelvin"
      extends Modelica.Units.Icons.Conversion;
      input SI.SpecificHeatCapacity J_kgK "Value in joule per kilogram kelvin";
      output NonSI.SpecificHeatCapacity_kJpkgK kJ_kgK "Value in kilojoule per kilogram kelvin";
    algorithm
      kJ_kgK := (1/1000)*J_kgK;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from joule per kilogram kelvin to kilojoule per kilogram kelvin: <code>kJ_kgK := (1/1000)*J_kgK</code>. The input <code>J_kgK</code> is the value in joule per kilogram kelvin (type <a href=\"modelica://Modelica.Units.SI.SpecificHeatCapacity\">Modelica.Units.SI.SpecificHeatCapacity</a>), the output <code>kJ_kgK</code> the value in kilojoule per kilogram kelvin (type <a href=\"modelica://Requirements.Units.NonSI.SpecificHeatCapacity_kJpkgK\">NonSI.SpecificHeatCapacity_kJpkgK</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_kJpkgK\">from_kJpkgK</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_kJpkgK(from_kJpkgK(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_kJpkgK;

    function from_kJpkgK "Convert from kilojoule per kilogram kelvin to joule per kilogram kelvin"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.SpecificHeatCapacity_kJpkgK kJ_kgK "Value in kilojoule per kilogram kelvin";
      output SI.SpecificHeatCapacity J_kgK "Value in joule per kilogram kelvin";
    algorithm
      J_kgK := 1000*kJ_kgK;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilojoule per kilogram kelvin to joule per kilogram kelvin: <code>J_kgK := 1000*kJ_kgK</code>. The input <code>kJ_kgK</code> is the value in kilojoule per kilogram kelvin (type <a href=\"modelica://Requirements.Units.NonSI.SpecificHeatCapacity_kJpkgK\">NonSI.SpecificHeatCapacity_kJpkgK</a>), the output <code>J_kgK</code> the value in joule per kilogram kelvin (type <a href=\"modelica://Modelica.Units.SI.SpecificHeatCapacity\">Modelica.Units.SI.SpecificHeatCapacity</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_kJpkgK\">to_kJpkgK</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_kJpkgK(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_kJpkgK(from_kJpkgK(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_kJpkgK;

    function to_gpcm3 "Convert from kilogram per cubic metre to gram per cubic centimetre"
      extends Modelica.Units.Icons.Conversion;
      input SI.Density kg_m3 "Value in kilogram per cubic metre";
      output NonSI.Density_gpcm3 g_cm3 "Value in gram per cubic centimetre";
    algorithm
      g_cm3 := (1/1000)*kg_m3;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from kilogram per cubic metre to gram per cubic centimetre: <code>g_cm3 := (1/1000)*kg_m3</code>. The input <code>kg_m3</code> is the value in kilogram per cubic metre (type <a href=\"modelica://Modelica.Units.SI.Density\">Modelica.Units.SI.Density</a>), the output <code>g_cm3</code> the value in gram per cubic centimetre (type <a href=\"modelica://Requirements.Units.NonSI.Density_gpcm3\">NonSI.Density_gpcm3</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_gpcm3\">from_gpcm3</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_gpcm3(from_gpcm3(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_gpcm3;

    function from_gpcm3 "Convert from gram per cubic centimetre to kilogram per cubic metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Density_gpcm3 g_cm3 "Value in gram per cubic centimetre";
      output SI.Density kg_m3 "Value in kilogram per cubic metre";
    algorithm
      kg_m3 := 1000*g_cm3;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from gram per cubic centimetre to kilogram per cubic metre: <code>kg_m3 := 1000*g_cm3</code>. The input <code>g_cm3</code> is the value in gram per cubic centimetre (type <a href=\"modelica://Requirements.Units.NonSI.Density_gpcm3\">NonSI.Density_gpcm3</a>), the output <code>kg_m3</code> the value in kilogram per cubic metre (type <a href=\"modelica://Modelica.Units.SI.Density\">Modelica.Units.SI.Density</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_gpcm3\">to_gpcm3</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_gpcm3(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_gpcm3(from_gpcm3(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_gpcm3;

    function to_mPas "Convert from pascal second to millipascal second"
      extends Modelica.Units.Icons.Conversion;
      input SI.DynamicViscosity Pas "Value in pascal second";
      output NonSI.DynamicViscosity_mPas mPas "Value in millipascal second";
    algorithm
      mPas := 1000*Pas;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from pascal second to millipascal second: <code>mPas := 1000*Pas</code>. The input <code>Pas</code> is the value in pascal second (type <a href=\"modelica://Modelica.Units.SI.DynamicViscosity\">Modelica.Units.SI.DynamicViscosity</a>), the output <code>mPas</code> the value in millipascal second (type <a href=\"modelica://Requirements.Units.NonSI.DynamicViscosity_mPas\">NonSI.DynamicViscosity_mPas</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mPas\">from_mPas</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mPas(from_mPas(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mPas;

    function from_mPas "Convert from millipascal second to pascal second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.DynamicViscosity_mPas mPas "Value in millipascal second";
      output SI.DynamicViscosity Pas "Value in pascal second";
    algorithm
      Pas := (1/1000)*mPas;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from millipascal second to pascal second: <code>Pas := (1/1000)*mPas</code>. The input <code>mPas</code> is the value in millipascal second (type <a href=\"modelica://Requirements.Units.NonSI.DynamicViscosity_mPas\">NonSI.DynamicViscosity_mPas</a>), the output <code>Pas</code> the value in pascal second (type <a href=\"modelica://Modelica.Units.SI.DynamicViscosity\">Modelica.Units.SI.DynamicViscosity</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mPas\">to_mPas</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mPas(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mPas(from_mPas(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mPas;

    function to_cm2 "Convert from square metre to square centimetre"
      extends Modelica.Units.Icons.Conversion;
      input SI.Area m2 "Value in square metre";
      output NonSI.Area_cm2 cm2 "Value in square centimetre";
    algorithm
      cm2 := 10000*m2;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from square metre to square centimetre: <code>cm2 := 10000*m2</code>. The input <code>m2</code> is the value in square metre (type <a href=\"modelica://Modelica.Units.SI.Area\">Modelica.Units.SI.Area</a>), the output <code>cm2</code> the value in square centimetre (type <a href=\"modelica://Requirements.Units.NonSI.Area_cm2\">NonSI.Area_cm2</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_cm2\">from_cm2</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_cm2(from_cm2(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_cm2;

    function from_cm2 "Convert from square centimetre to square metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Area_cm2 cm2 "Value in square centimetre";
      output SI.Area m2 "Value in square metre";
    algorithm
      m2 := (1/10000)*cm2;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from square centimetre to square metre: <code>m2 := (1/10000)*cm2</code>. The input <code>cm2</code> is the value in square centimetre (type <a href=\"modelica://Requirements.Units.NonSI.Area_cm2\">NonSI.Area_cm2</a>), the output <code>m2</code> the value in square metre (type <a href=\"modelica://Modelica.Units.SI.Area\">Modelica.Units.SI.Area</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_cm2\">to_cm2</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_cm2(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_cm2(from_cm2(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_cm2;

    function to_mm2 "Convert from square metre to square millimetre"
      extends Modelica.Units.Icons.Conversion;
      input SI.Area m2 "Value in square metre";
      output NonSI.Area_mm2 mm2 "Value in square millimetre";
    algorithm
      mm2 := 1000000*m2;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from square metre to square millimetre: <code>mm2 := 1000000*m2</code>. The input <code>m2</code> is the value in square metre (type <a href=\"modelica://Modelica.Units.SI.Area\">Modelica.Units.SI.Area</a>), the output <code>mm2</code> the value in square millimetre (type <a href=\"modelica://Requirements.Units.NonSI.Area_mm2\">NonSI.Area_mm2</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mm2\">from_mm2</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mm2(from_mm2(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mm2;

    function from_mm2 "Convert from square millimetre to square metre"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.Area_mm2 mm2 "Value in square millimetre";
      output SI.Area m2 "Value in square metre";
    algorithm
      m2 := (1/1000000)*mm2;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from square millimetre to square metre: <code>m2 := (1/1000000)*mm2</code>. The input <code>mm2</code> is the value in square millimetre (type <a href=\"modelica://Requirements.Units.NonSI.Area_mm2\">NonSI.Area_mm2</a>), the output <code>m2</code> the value in square metre (type <a href=\"modelica://Modelica.Units.SI.Area\">Modelica.Units.SI.Area</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mm2\">to_mm2</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mm2(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mm2(from_mm2(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mm2;

    function to_mT "Convert from tesla to millitesla"
      extends Modelica.Units.Icons.Conversion;
      input SI.MagneticFluxDensity T "Value in tesla";
      output NonSI.MagneticFluxDensity_mT mT "Value in millitesla";
    algorithm
      mT := 1000*T;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from tesla to millitesla: <code>mT := 1000*T</code>. The input <code>T</code> is the value in tesla (type <a href=\"modelica://Modelica.Units.SI.MagneticFluxDensity\">Modelica.Units.SI.MagneticFluxDensity</a>), the output <code>mT</code> the value in millitesla (type <a href=\"modelica://Requirements.Units.NonSI.MagneticFluxDensity_mT\">NonSI.MagneticFluxDensity_mT</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_mT\">from_mT</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_mT(from_mT(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_mT;

    function from_mT "Convert from millitesla to tesla"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.MagneticFluxDensity_mT mT "Value in millitesla";
      output SI.MagneticFluxDensity T "Value in tesla";
    algorithm
      T := (1/1000)*mT;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from millitesla to tesla: <code>T := (1/1000)*mT</code>. The input <code>mT</code> is the value in millitesla (type <a href=\"modelica://Requirements.Units.NonSI.MagneticFluxDensity_mT\">NonSI.MagneticFluxDensity_mT</a>), the output <code>T</code> the value in tesla (type <a href=\"modelica://Modelica.Units.SI.MagneticFluxDensity\">Modelica.Units.SI.MagneticFluxDensity</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_mT\">to_mT</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_mT(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_mT(from_mT(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_mT;

    function to_barps "Convert from pascal per second to bar per second"
      extends Modelica.Units.Icons.Conversion;
      input SI.PressureSlope Pa_s "Value in pascal per second";
      output NonSI.PressureSlope_barps bar_s "Value in bar per second";
    algorithm
      bar_s := (1/100000)*Pa_s;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from pascal per second to bar per second: <code>bar_s := (1/100000)*Pa_s</code>. The input <code>Pa_s</code> is the value in pascal per second (type <a href=\"modelica://Modelica.Units.SI.PressureSlope\">Modelica.Units.SI.PressureSlope</a>), the output <code>bar_s</code> the value in bar per second (type <a href=\"modelica://Requirements.Units.NonSI.PressureSlope_barps\">NonSI.PressureSlope_barps</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.from_barps\">from_barps</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to give a variable of the model in the unit in which the requirement states it; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts it through the round trip <code>to_barps(from_barps(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end to_barps;

    function from_barps "Convert from bar per second to pascal per second"
      extends Modelica.Units.Icons.Conversion;
      input NonSI.PressureSlope_barps bar_s "Value in bar per second";
      output SI.PressureSlope Pa_s "Value in pascal per second";
    algorithm
      Pa_s := 100000*bar_s;
      annotation (Inline=true, Documentation(info="<html>
<p>Convert from bar per second to pascal per second: <code>Pa_s := 100000*bar_s</code>. The input <code>bar_s</code> is the value in bar per second (type <a href=\"modelica://Requirements.Units.NonSI.PressureSlope_barps\">NonSI.PressureSlope_barps</a>), the output <code>Pa_s</code> the value in pascal per second (type <a href=\"modelica://Modelica.Units.SI.PressureSlope\">Modelica.Units.SI.PressureSlope</a>). The inverse is <a href=\"modelica://Requirements.Units.Conversions.to_barps\">to_barps</a>.</p>
<p>The conversion is a multiplication by a constant factor, without offset, so it converts differences and rates alike; it is exact up to floating-point rounding and has no limits on the input. The function is inlined. A check model uses it to write a value of a requirement in the unit in which the requirement states it, <code>from_barps(&lt;value as written&gt;)</code>, so that the model reads like the statement; see <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts its factor and the round trip <code>to_barps(from_barps(7))</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end from_barps;

    annotation (Documentation(info="<html>
<p>Conversion functions in the manner of <a href=\"modelica://Modelica.Units.Conversions\">Modelica.Units.Conversions</a> for the non-SI units of <a href=\"modelica://Requirements.Units.NonSI\">NonSI</a>: <code>from_&lt;unit&gt;</code> converts a value written in the non-SI unit to the SI unit, <code>to_&lt;unit&gt;</code> the reverse; every function is inlined. A check model, hand-written or generated from a requirement statement, can write every quantity of the statement as <code>from_&lt;unit&gt;(&lt;value as written&gt;)</code>, so the model reads like the statement and the conversion is this library's, not the author's (or a generator's) arithmetic; a plant variable that is in a non-SI unit is converted the same way into the SI output the check reads, which keeps the original unit in its <code>displayUnit</code>. Units that <code>Modelica.Units.Conversions</code> already covers (degC, bar, rpm, km/h, min, h, ...) are taken from there.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Conversions;

  package Phasors "Transformations between the polar and the rectangular form of a phasor"
    extends Modelica.Icons.Package;

    function magnitude "Magnitude of a phasor from its real and imaginary parts"
      extends Modelica.Icons.Function;
      input Real re "Real part";
      input Real im "Imaginary part";
      output Real r "Magnitude, in the unit of the parts";
    algorithm
      r := sqrt(re^2 + im^2);
      annotation (Inline=true, Documentation(info="<html>
<p>Rectangular to polar: the magnitude <code>sqrt(re^2 + im^2)</code>, in the unit of the parts. For a <code>Complex</code> it equals <a href=\"modelica://Modelica.ComplexMath.abs\">Modelica.ComplexMath.abs</a>.</p>
<p>Inputs are the real part <code>re</code> and the imaginary part <code>im</code> of the phasor, output its magnitude <code>r</code> &ge; 0. For an RMS phasor of the MSL's quasi-static libraries the magnitude is an RMS value. The phase angle of the same phasor is <a href=\"modelica://Requirements.Units.Phasors.phaseAngle\">phaseAngle</a>; the inverse transformation is <a href=\"modelica://Requirements.Units.Phasors.realPart\">realPart</a> and <a href=\"modelica://Requirements.Units.Phasors.imaginaryPart\">imaginaryPart</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Examples.Elementary.Units.Phasors</a> asserts it against its closed form and the round trip between the two forms.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end magnitude;

    function phaseAngle "Phase angle of a phasor from its real and imaginary parts, in (-pi, pi]"
      extends Modelica.Icons.Function;
      input Real re "Real part";
      input Real im "Imaginary part";
      output SI.Angle phi "Phase angle, in (-pi, pi]";
    algorithm
      phi := Modelica.Math.atan2(im, re);
      annotation (Inline=true, Documentation(info="<html>
<p>Rectangular to polar: the phase angle <code>atan2(im, re)</code>, in (-pi, pi]. A phasor of zero magnitude has phase angle 0. For a <code>Complex</code> it equals <a href=\"modelica://Modelica.ComplexMath.arg\">Modelica.ComplexMath.arg</a>.</p>
<p>Inputs are the real and imaginary parts, in the same unit; the output <code>phi</code> is in radian. The magnitude is <a href=\"modelica://Requirements.Units.Phasors.magnitude\">magnitude</a>; the angle relative to another phasor is <a href=\"modelica://Requirements.Units.Phasors.phaseDifference\">phaseDifference</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Examples.Elementary.Units.Phasors</a> asserts it against its closed form and the round trip between the two forms.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end phaseAngle;

    function realPart "Real part of a phasor from its magnitude and phase angle"
      extends Modelica.Icons.Function;
      input Real r "Magnitude";
      input SI.Angle phi "Phase angle";
      output Real re "Real part, in the unit of the magnitude";
    algorithm
      re := r*cos(phi);
      annotation (Inline=true, Documentation(info="<html>
<p>Polar to rectangular: the real part <code>r*cos(phi)</code>, in the unit of the magnitude.</p>
<p>Inputs are the magnitude <code>r</code> and the phase angle <code>phi</code> [rad] of a phasor given in polar form (as power-system libraries often carry it); <code>phi</code> may be any angle, it need not be wrapped. The output is the real part <code>re</code>, as a <code>Complex</code> holds it. The imaginary part is <a href=\"modelica://Requirements.Units.Phasors.imaginaryPart\">imaginaryPart</a>; the inverse transformation is <a href=\"modelica://Requirements.Units.Phasors.magnitude\">magnitude</a> and <a href=\"modelica://Requirements.Units.Phasors.phaseAngle\">phaseAngle</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Examples.Elementary.Units.Phasors</a> asserts it against its closed form and the round trip between the two forms.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end realPart;

    function imaginaryPart "Imaginary part of a phasor from its magnitude and phase angle"
      extends Modelica.Icons.Function;
      input Real r "Magnitude";
      input SI.Angle phi "Phase angle";
      output Real im "Imaginary part, in the unit of the magnitude";
    algorithm
      im := r*sin(phi);
      annotation (Inline=true, Documentation(info="<html>
<p>Polar to rectangular: the imaginary part <code>r*sin(phi)</code>, in the unit of the magnitude.</p>
<p>Inputs are the magnitude <code>r</code> and the phase angle <code>phi</code> [rad] of a phasor given in polar form (as power-system libraries often carry it); <code>phi</code> may be any angle, it need not be wrapped. The output is the imaginary part <code>im</code>, as a <code>Complex</code> holds it. The real part is <a href=\"modelica://Requirements.Units.Phasors.realPart\">realPart</a>; the inverse transformation is <a href=\"modelica://Requirements.Units.Phasors.magnitude\">magnitude</a> and <a href=\"modelica://Requirements.Units.Phasors.phaseAngle\">phaseAngle</a>. <a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Examples.Elementary.Units.Phasors</a> asserts it against its closed form and the round trip between the two forms.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end imaginaryPart;

    function wrapAngle "Angle wrapped to (-pi, pi]"
      extends Modelica.Icons.Function;
      input SI.Angle phi "Angle";
      output SI.Angle phiWrapped "The same direction, in (-pi, pi]";
    algorithm
      phiWrapped := phi - 2*Modelica.Constants.pi*ceil((phi - Modelica.Constants.pi)/(2*Modelica.Constants.pi));
      annotation (Inline=true, Documentation(info="<html>
<p>The angle of the same direction in (-pi, pi]: pi stays pi, -pi becomes pi, 3*pi/2 becomes -pi/2. A phase angle of a model given in polar form is wrapped by it, so every phase angle a requirement reads is in the same range as <a href=\"modelica://Requirements.Units.Phasors.phaseAngle\">phaseAngle</a>'s.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end wrapAngle;

    function phaseDifference "Phase angle of one phasor relative to another, wrapped to (-pi, pi]"
      extends Modelica.Icons.Function;
      input SI.Angle phi1 "Phase angle of the phasor";
      input SI.Angle phi2 "Phase angle of the reference phasor";
      output SI.Angle dphi "phi1 - phi2, wrapped to (-pi, pi]";
    algorithm
      dphi := wrapAngle(phi1 - phi2);
      annotation (Inline=true, Documentation(info="<html>
<p>The phase angle of a phasor relative to a reference phasor, <code>phi1 - phi2</code> wrapped to (-pi, pi]: positive when the phasor leads the reference. The angle of a current relative to its voltage is the negative of the power-factor angle of an inductive load.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
    end phaseDifference;

    annotation (Documentation(info="<html>
<p>A phasor (a quasi-static voltage or current, as in <a href=\"modelica://Modelica.Electrical.QuasiStatic\">Modelica.Electrical.QuasiStatic</a>) is
written in one of two coordinate systems: rectangular (real and imaginary part, as a <code>Complex</code> holds it) or polar
(magnitude and phase angle, as power-system libraries often carry it). A requirement may name either form, whichever form
the model has. These functions transform between the two, in both directions, and give a phase angle relative to another
phasor; every phase angle they return is in (-pi, pi]. The magnitude is the one the model carries: the MSL's quasi-static
phasors are RMS phasors, so their magnitude is an RMS value. A check model, hand-written or generated, writes
<code>magnitude(v.re, v.im)</code>, not the formula. <a href=\"modelica://Requirements.Examples.Elementary.Units.Phasors\">Examples.Elementary.Units.Phasors</a>
asserts every function.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
  end Phasors;

  annotation (Documentation(info="<html>
<p>Non-SI unit types and their conversions to and from SI, complementing <a href=\"modelica://Modelica.Units\">Modelica.Units</a>: a requirement is written in the units its domain uses (an altitude in kft, an air flow in kg/min, a cabin pressure in mbar), a model computes in SI, and the conversion between the two must be one function with one factor, in the library, never a number typed into a generated model. <a href=\"modelica://Requirements.Examples.Elementary.Units.Conversions\">Examples.Elementary.Units.Conversions</a> asserts every factor.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end Units;
