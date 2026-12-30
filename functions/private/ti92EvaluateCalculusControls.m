%=============================================================================
function [ok, text, result] = ti92EvaluateCalculusControls(state, operation)
  controls = state.controls;
  if nargin < 2
    operation = controls.calculusOperation.Value;
  end
  try
    if strcmp(controls.calculusParameter.Enable, 'on')
      parameter = eval(char(controls.calculusParameter.Value));
      if ~isnumeric(parameter) || any(~isfinite(parameter(:)))
        error('calculator:Ti:calculusParameterOperationParameterFiniteNumeric', 'Operation parameter must be finite and numeric.');
      end
    else
      parameter = 6;
    end
    [ok, text, result] = ti92CalculusCalculate( ...
    controls.calculusExpression.Value, controls.calculusVariable.Value, ...
    controls.calculusPoint.Value, controls.calculusLower.Value, ...
    controls.calculusUpper.Value, operation, parameter);
  catch e
    ok = false;
    text = e.message;
    result = [];
  end
end
%=============================================================================
