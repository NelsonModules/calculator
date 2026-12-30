%=============================================================================
function [ok, text, result, tValues, yValues] = ti92OdeAnalysisCalculate( ...
  expression, initialText, first, last, method, steps, operation, parameterText)
  result = [];
  tValues = [];
  yValues = [];
  [ok, text, tValues, yValues] = ...
  ti92OdeData(expression, initialText, first, last, method, steps);
  if ~ok
    return
  end
  try
    operation = char(operation);
    parameter = [];
    if ti92OdeAnalysisUsesParameter(operation)
      parameter = eval(char(parameterText));
      if ~isnumeric(parameter) || any(~isfinite(parameter(:)))
        error('calculator:Ti:odeAnalysisParameter', 'The operation parameter must be finite and numeric.');
      end
    end
    result = ti92OdeAnalysisResult(expression, initialText, first, last, ...
    steps, operation, parameter, tValues, yValues);
    text = 'Differential-equation analysis calculated.';
  catch e
    ok = false;
    text = e.message;
    result = [];
  end
end

function result = ti92OdeAnalysisUsesParameter(operation)
  result = any(strcmp(operation, {'State at time', 'Component extrema', ...
  'Zero crossings', 'First target crossing', 'Equilibrium scan', ...
  'Equilibrium stability', 'Jacobian at state', 'Linearized eigenvalues', ...
  'Direction field'}));
end
%=============================================================================
