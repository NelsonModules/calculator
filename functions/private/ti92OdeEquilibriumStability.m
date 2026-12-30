%=============================================================================
function result = ti92OdeEquilibriumStability(expression, time, equilibria)
  derivatives = zeros(size(equilibria));
  classifications = cell(size(equilibria));
  for k = 1:numel(equilibria)
    point = equilibria(k);
    step = sqrt(eps) * max(1, abs(point));
    plus = ti92OdeEvaluateSlope(time, point + step, expression);
    minus = ti92OdeEvaluateSlope(time, point - step, expression);
    derivatives(k) = (plus - minus) / (2 * step);
    if derivatives(k) < -1e-7
      classifications{k} = 'stable';
    elseif derivatives(k) > 1e-7
      classifications{k} = 'unstable';
    else
      classifications{k} = 'neutral or inconclusive';
    end
  end
  result = struct('equilibria', equilibria, 'eigenvalues', derivatives, ...
  'classification', {classifications});
end
%=============================================================================
