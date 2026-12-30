%=============================================================================
function [ok, text, result] = ti92EvaluatePolynomialControls(state)
  [ok, text, result] = ti92PolynomialCalculate( ...
  state.controls.polynomialA.Value, state.controls.polynomialB.Value, ...
  state.controls.polynomialOperation.Value, state.controls.polynomialParameter.Value);
end
%=============================================================================
