%=============================================================================
function result = ti92SolverMultiplicity(fn, root)
  residual = fn(root);
  first = ti92NumericDerivative(fn, root, 1);
  second = ti92NumericDerivative(fn, root, 2);
  multiplicity = ti92MultiplicityEstimate(residual, first, second);
  derivativeValue = first;
  if isnan(multiplicity)
    [multiplicity, derivativeValue] = ti92MultiplicityFromDerivatives(fn, root);
  end
  result = struct('root', root, 'multiplicity', multiplicity, ...
  'firstNonzeroDerivative', derivativeValue, 'residual', residual);
end

function multiplicity = ti92MultiplicityEstimate(value, first, second)
  multiplicity = NaN;
  if first == 0 || ~isfinite(first) || ~isfinite(second)
    return
  end
  estimate = 1 / (1 - value * second / first^2);
  candidate = round(estimate);
  if candidate >= 1 && candidate <= 8 && abs(estimate - candidate) <= 0.25
    multiplicity = candidate;
  end
end

function [multiplicity, derivativeValue] = ti92MultiplicityFromDerivatives(fn, root)
  multiplicity = NaN;
  derivativeValue = NaN;
  for order = 1:8
    value = ti92NumericDerivative(fn, root, order);
    if abs(value) > 1e-3 * max(1, abs(root))
      multiplicity = order;
      derivativeValue = value;
      break
    end
  end
end
%=============================================================================
