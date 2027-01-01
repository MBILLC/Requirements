within Requirements.Units;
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
  type TemperatureSlope_Kpmin = Real (final quantity="TemperatureSlope", final unit="K/min") "Temperature slope in kelvins per minute (heating and cooling rates)";
  type Velocity_mmps = Real (final quantity="Velocity", final unit="mm/s") "Velocity in millimetres per second (machine axes)";
  type Percent = Real (final quantity="Dimensionless", final unit="%") "A ratio in percent (a mass imbalance, an efficiency, a fraction of a range)";

  annotation (Documentation(info="<html>
<p>Type definitions of non-SI units in the manner of <a href=\"modelica://Modelica.Units.NonSI\">Modelica.Units.NonSI</a>, for the units that package does not define and that requirements written in engineering practice use (feet and thousands of feet for altitudes, kg/min for air flows, kPa and mbar for cabin pressures, milliseconds, kilowatts, ratios in percent), and the display units of the quantities the MSL's connectors carry (deg/s, l/min and m3/h, kJ/kg, g/kg, mH and uH, mWb) and of the quantities of its components (kOhm, MOhm and mOhm, uF, nF and pF, kV.A, kvar, kJ/(kg.K), g/cm3, mPa.s, cm2 and mm2, mT, bar/s, K/min, mm/s). The corresponding conversion functions are in <a href=\"modelica://Requirements.Units.Conversions\">Conversions</a>. A quantity that <code>Modelica.Units.NonSI</code> already defines (degC, bar, rpm, km/h, min, h, ...) is not repeated here.</p>
<p><b>Organisation.</b> Every type is a <code>Real</code> with a final <code>quantity</code> (the physical quantity, named as in the SI types) and a final <code>unit</code> in the non-SI unit. The name is <code>&lt;Quantity&gt;_&lt;unit&gt;</code>, with the unit spelled out in ASCII: <code>p</code> for \"per\" (<code>MassFlowRate_kgpmin</code> is kg/min), <code>u</code> for micro (<code>Inductance_uH</code>), a trailing number for a power (<code>Area_cm2</code>, <code>AngularAcceleration_degps2</code>); the description string of each type names the unit and, where it helps, the engineering use.</p>
<p><b>Use.</b> Declare a parameter or a variable that holds a value in a non-SI unit with one of these types, for example <code>parameter Requirements.Units.NonSI.Length_kft h_max = 8 \"Maximum cabin altitude\"</code>, and convert it to SI with the matching <code>from_&lt;unit&gt;</code> function before it meets an SI signal; a variable of the model is converted with <code>to_&lt;unit&gt;</code>. Since the unit attribute is final, a tool that checks units can detect a value in one of these types that is equated with an SI variable without conversion. To show an SI variable in one of these units, a <code>displayUnit</code> suffices; the types are for values that are <em>stored</em> in the non-SI unit (a requirement's limit as written, a column of a measured file, a plant model that computes in that unit).</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end NonSI;
