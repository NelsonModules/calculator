%=============================================================================
function coefficients = ti92FitLogisticRegression(x, y, options)
  settings = ti92RegressionOptions('logistic', options);
  span = max(y) - min(y);
  xRange = max(x) - min(x);
  if span == 0 || xRange == 0
    error('calculator:Ti:regressionRankLogisticRegressionRequiresVarying', 'Logistic regression requires varying X and Y values.');
  end
  trend = sum((x - mean(x)) .* (y - mean(y)));
  direction = 1;
  if trend < 0
    direction = -1;
  end
  centers = quantile(x, [0.25 0.5 0.75]);
  rates = [1 2 4] / xRange;
  maxIterations = max(200, 20 * settings.iterations);
  solverOptions = optimset('Display', 'off', 'MaxIter', maxIterations, ...
  'MaxFunEvals', 4 * maxIterations, 'TolX', 1e-10, 'TolFun', 1e-10);
  bestCost = Inf;
  best = [];
  for centerIndex = 1:numel(centers)
    for rateIndex = 1:numel(rates)
      initial = [min(y), log(span), log(rates(rateIndex)), centers(centerIndex)];
      candidate = fminsearch(@(p) ti92LogisticCost(p, x, y, direction), ...
      initial, solverOptions);
      cost = ti92LogisticCost(candidate, x, y, direction);
      if isfinite(cost) && cost < bestCost
        best = candidate;
        bestCost = cost;
      end
    end
  end
  if isempty(best)
    error('calculator:Ti:regressionConvergenceLogisticRegressionDidNot', 'Logistic regression did not converge.');
  end
  offset = best(1);
  amplitude = exp(best(2));
  rate = exp(best(3));
  center = best(4);
  exponent = -direction * rate;
  multiplier = exp(direction * rate * center);
  if ~isfinite(multiplier)
    error('calculator:Ti:regressionConvergenceLogisticRegressionCoefficientsExceed', 'Logistic regression coefficients exceed the numeric range.');
  end
  coefficients = [amplitude; multiplier; exponent; offset];
end

function cost = ti92LogisticCost(parameters, x, y, direction)
  offset = parameters(1);
  amplitude = exp(parameters(2));
  rate = exp(parameters(3));
  center = parameters(4);
  exponent = -direction * rate * (x - center);
  exponent = min(700, max(-700, exponent));
  fitted = offset + amplitude ./ (1 + exp(exponent));
  residual = y - fitted;
  cost = sum(residual.^2);
  if ~isfinite(cost)
    cost = realmax;
  end
end
%=============================================================================
