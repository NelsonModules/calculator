%=============================================================================
function result = ti92CalculusNewton(fn, point, iterations)
  iterations = ti92CalculusCount(iterations, 1, 50, 'Newton iterations');
  result = zeros(iterations + 1, 3);
  current = point;
  for k = 0:iterations
    value = fn(current);
    result(k + 1, :) = [k current value];
    if k < iterations
      derivative = ti92NumericDerivative(fn, current, 1);
      if abs(derivative) <= eps * max(1, abs(value))
        error('calculator:Ti:calculusNewton', 'Newton iteration encountered a zero derivative.');
      end
      current = current - value / derivative;
    end
  end
end
%=============================================================================
