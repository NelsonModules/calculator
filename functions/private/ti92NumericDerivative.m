%=============================================================================
function result = ti92NumericDerivative(fn, values, order)
  if nargin < 3
    order = 1;
  end
  if ~isscalar(order) || order ~= fix(order) || order < 1 || order > 8
    error('calculator:Ti:calculusOrder', 'Derivative order must be from 1 to 8.');
  end
  result = zeros(size(values));
  for index = 1:numel(values)
    result(index) = ti92ScalarDerivative(fn, values(index), order);
  end
end

function result = ti92ScalarDerivative(fn, value, order)
  if order == 1
    step = eps^(1 / 3) * max(1, abs(value));
    result = (fn(value + step) - fn(value - step)) / (2 * step);
    return
  elseif order == 2
    step = eps^(1 / 4) * max(1, abs(value));
    result = (fn(value + step) - 2 * fn(value) + fn(value - step)) / step^2;
    return
  end
  radius = max(3, order + 1);
  offsets = (-radius:radius).';
  step = eps^(1 / (order + 3)) * max(1, abs(value));
  nodes = offsets * step;
  count = numel(nodes);
  equations = zeros(count, count);
  for power = 0:count - 1
    equations(power + 1, :) = (nodes.'.^power) / factorial(power);
  end
  target = zeros(count, 1);
  target(order + 1) = 1;
  weights = equations \ target;
  samples = zeros(count, 1);
  for k = 1:count
    samples(k) = fn(value + nodes(k));
  end
  result = weights.' * samples;
end
%=============================================================================
