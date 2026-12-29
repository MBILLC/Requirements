within Testing.SignalAnalysis.ApproximateDerivativeWithFilter;
model FirstOrder "Order 1"
  extends Base(
    dut(order=1),
    yCheck(expected=if time < 1 then 0 else 3*(1 - exp(-(2*Modelica.Constants.pi*0.5/sqrt(10^(0.3/1) - 1))*(time - 1)))));
  annotation (experiment(StopTime=5, Tolerance=1e-8),
    Documentation(info="<html>
<p>Order 1.</p>
<p>MC/DC role: pairs with <code>Base</code> for the order</p>
<p>Copyright &copy; 2026 Model Based Innovation LLC. All rights reserved.</p>
</html>"),
    __CMP_Establishes(schema="0.1", claims={"signal-approximate-derivative-with-filter.output/definition"}));
end FirstOrder;
