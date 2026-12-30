%=============================================================================
function result = ti92OdeSolverErrors(expression, initialText, first, last, steps, operation)
  [ok, text, unused, reference] = ...
  ti92OdeData(expression, initialText, first, last, 'Adaptive RK', steps);
  ti92RequireOdeResult(ok, text);
  [ok, text, unused, euler] = ...
  ti92OdeData(expression, initialText, first, last, 'Euler', steps);
  ti92RequireOdeResult(ok, text);
  [ok, text, unused, rk4] = ...
  ti92OdeData(expression, initialText, first, last, 'RK4', steps);
  ti92RequireOdeResult(ok, text);
  eulerError = abs(euler(end, :) - reference(end, :));
  rk4Error = abs(rk4(end, :) - reference(end, :));
  if strcmp(operation, 'Euler final error')
    result = eulerError;
  elseif strcmp(operation, 'RK4 final error')
    result = rk4Error;
  else
    result = struct('eulerError', eulerError, 'rk4Error', rk4Error, ...
    'eulerMaximum', max(eulerError), 'rk4Maximum', max(rk4Error));
  end
end

function ti92RequireOdeResult(ok, text)
  if ~ok
    error('calculator:Ti:odeAnalysisSolver', text);
  end
end
%=============================================================================
