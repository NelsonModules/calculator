%=============================================================================
function jacobian = ti92OdeJacobian(expression, time, state)
  if ~isnumeric(state) || ~isvector(state) || isempty(state) || ...
    any(~isfinite(state(:)))
    error('calculator:Ti:odeAnalysisState', 'Linearization state must be a finite numeric vector.');
  end
  state = state(:);
  count = numel(state);
  jacobian = zeros(count, count);
  for column = 1:count
    step = sqrt(eps) * max(1, abs(state(column)));
    plusState = state;
    minusState = state;
    plusState(column) = plusState(column) + step;
    minusState(column) = minusState(column) - step;
    plus = ti92OdeEvaluateSlope(time, plusState, expression);
    minus = ti92OdeEvaluateSlope(time, minusState, expression);
    jacobian(:, column) = (plus - minus) / (2 * step);
  end
end
%=============================================================================
