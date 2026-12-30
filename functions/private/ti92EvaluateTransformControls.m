%=============================================================================
function [ok, text, result, xValues, plotLabel] = ti92EvaluateTransformControls(state)
  controls = state.controls;
  [ok, message, result, xValues, plotLabel] = ti92TransformCalculate( ...
  controls.transformA.Value, controls.transformB.Value, ...
  controls.transformOperation.Value, controls.transformParameter.Value);
  text = message;
  if ok
    valueText = ti92FormatValue(result, state.numberFormat, state.displayDigits, ...
    state.complexFormat, state.angleMode, state.vectorFormat);
    text = [char(controls.transformOperation.Value), ':', newline(), valueText];
  end
end
%=============================================================================
