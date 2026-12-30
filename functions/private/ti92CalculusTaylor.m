%=============================================================================
function coefficients = ti92CalculusTaylor(fn, point, order)
  order = ti92CalculusCount(order, 0, 8, 'Taylor order');
  coefficients = zeros(1, order + 1);
  coefficients(1) = fn(point);
  for k = 1:order
    coefficients(k + 1) = ti92NumericDerivative(fn, point, k) / factorial(k);
  end
end
%=============================================================================
