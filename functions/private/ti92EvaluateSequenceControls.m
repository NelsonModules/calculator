%=============================================================================
function [ok, text, result, nValues, yValues] = ti92EvaluateSequenceControls(state)
  controls = state.controls;
  [ok, text, result, nValues, yValues] = ti92SequenceCalculate( ...
  controls.sequenceExpression.Value, controls.sequenceInitial.Value, ...
  controls.sequenceFirst.Value, controls.sequenceLast.Value, ...
  controls.sequenceOperation.Value, controls.sequenceParameter.Value);
  if ok
    valueText = ti92FormatValue(result, state.numberFormat, state.displayDigits, ...
    state.complexFormat, state.angleMode, state.vectorFormat);
    text = [char(controls.sequenceOperation.Value), ':', newline(), valueText];
  end
end
%=============================================================================
