%=============================================================================
function [ok, text, result, analysis] = ti92EvaluateConicControls(state)
  ok = false;
  text = '';
  result = [];
  analysis = [];
  try
    coefficients = ti92ConicVector(state.controls.conicCoefficients.Value, 6, ...
    'Coefficients');
    operation = char(state.controls.conicOperation.Value);
    point = state.controls.conicPoint.Value;
    [result, analysis] = ti92ConicCalculate(coefficients, operation, point);
    valueText = ti92FormatValue(result, state.numberFormat, state.displayDigits, ...
    state.complexFormat, state.angleMode, state.vectorFormat);
    text = [analysis.type, newline(), operation, ':', newline(), valueText];
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
