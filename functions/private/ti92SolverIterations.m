%=============================================================================
function result = ti92SolverIterations(fn, guesses, minimum, maximum, command, steps)
  steps = ti92SolverCount(steps, 1, 200, 'Iteration count');
  if strcmp(command, 'newton')
    result = ti92SolverNewtonTable(fn, guesses, steps);
  elseif strcmp(command, 'secant')
    result = ti92SolverSecantTable(fn, guesses, steps);
  elseif strcmp(command, 'bisection')
    ti92RequireSolverRange(minimum, maximum);
    result = ti92SolverBisectionTable(fn, minimum, maximum, steps);
  else
    result = ti92SolverFixedPointTable(fn, guesses, steps);
  end
end

function result = ti92SolverNewtonTable(fn, guesses, steps)
  if numel(guesses) ~= 1
    error('calculator:Ti:solverGuessNewtonIterationRequiresOne', 'Newton iteration requires one guess.');
  end
  result = zeros(steps + 1, 3);
  value = guesses(1);
  for k = 0:steps
    residual = fn(value);
    result(k + 1, :) = [k value residual];
    if k < steps
      derivative = ti92NumericDerivative(fn, value, 1);
      if abs(derivative) <= eps * max(1, abs(residual))
        error('calculator:Ti:solverDerivative', 'Newton derivative is zero.');
      end
      value = value - residual / derivative;
    end
  end
end

function result = ti92SolverSecantTable(fn, guesses, steps)
  if numel(guesses) ~= 2
    error('calculator:Ti:solverGuessSecantIterationRequiresTwo', 'Secant iteration requires two guesses.');
  end
  previous = guesses(1);
  value = guesses(2);
  result = zeros(steps + 1, 3);
  result(1, :) = [0 previous fn(previous)];
  for k = 1:steps
    previousResidual = fn(previous);
    residual = fn(value);
    denominator = residual - previousResidual;
    if denominator == 0
      error('calculator:Ti:solverSecant', 'Secant denominator is zero.');
    end
    next = value - residual * (value - previous) / denominator;
    result(k + 1, :) = [k value residual];
    previous = value;
    value = next;
  end
end

function result = ti92SolverBisectionTable(fn, left, right, steps)
  leftValue = fn(left);
  rightValue = fn(right);
  if leftValue * rightValue > 0
    error('calculator:Ti:solverBracket', 'Bisection range must bracket a sign change.');
  end
  result = zeros(steps, 4);
  for k = 1:steps
    middle = (left + right) / 2;
    middleValue = fn(middle);
    result(k, :) = [k middle middleValue right - left];
    if leftValue * middleValue <= 0
      right = middle;
      rightValue = middleValue;
    else
      left = middle;
      leftValue = middleValue;
    end
  end
end

function result = ti92SolverFixedPointTable(fn, guesses, steps)
  if numel(guesses) ~= 1
    error('calculator:Ti:solverGuessFixedPointIterationRequires', 'Fixed-point iteration requires one guess.');
  end
  value = guesses(1);
  result = zeros(steps + 1, 3);
  result(1, :) = [0 value NaN];
  for k = 1:steps
    next = fn(value);
    if ~isscalar(next) || ~isfinite(next)
      error('calculator:Ti:solverFixedPoint', 'Fixed-point expression must return one finite value.');
    end
    result(k + 1, :) = [k next next - value];
    value = next;
  end
end
%=============================================================================
