%=============================================================================
function jacobian = ti92SystemJacobian(values, equations, names)
  values = values(:);
  base = ti92SystemResidual(values, equations, names);
  jacobian = zeros(numel(base), numel(values));
  for column = 1:numel(values)
    step = eps^(1 / 3) * max(1, abs(values(column)));
    plus = values;
    minus = values;
    plus(column) = plus(column) + step;
    minus(column) = minus(column) - step;
    jacobian(:, column) = (ti92SystemResidual(plus, equations, names) - ...
    ti92SystemResidual(minus, equations, names)) / (2 * step);
  end
end
%=============================================================================
