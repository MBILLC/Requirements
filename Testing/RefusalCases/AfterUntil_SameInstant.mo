within Testing.RefusalCases;
model AfterUntil_SameInstant "Must be refused by Requirements.TimeLocators.AfterUntil"
  extends Testing.TimeLocators.AfterUntil.Base(u2_(t={2, 3}));
  annotation (Documentation(info="<html>
<p>Invalid on purpose: the run must stop with the message of the assert in <code>Requirements.TimeLocators.AfterUntil</code>.</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"));
end AfterUntil_SameInstant;
