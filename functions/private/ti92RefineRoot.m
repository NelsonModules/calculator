%=============================================================================
function value = ti92RefineRoot(fn, value, iterations)
  for k = 1:iterations
    functionValue = fn(value);
    derivative = ti92NumericDerivative(fn, value, 1);
    if abs(derivative) <= eps * max(1, abs(functionValue))
      return
    end
    value = value - functionValue / derivative;
  end
end
%=============================================================================
