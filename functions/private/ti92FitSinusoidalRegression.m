%=============================================================================
function coefficients = ti92FitSinusoidalRegression(x, y, options)
  settings = ti92RegressionOptions('sinusoidal', options);
  amplitude = (max(y) - min(y)) / 2;
  if amplitude == 0 || max(x) == min(x)
    error('calculator:Ti:regressionRankSinusoidalRegressionRequiresVarying', 'Sinusoidal regression requires varying X and Y values.');
  end
  baseFrequency = ti92SinusoidalFrequencySeed(x, y, settings.period);
  frequencyScales = [1 0.5 1.5 2 0.75 1.25 2.5 3 0.4 1.75 3.5 4];
  solverOptions = optimset('Display', 'off', 'MaxIter', 400, ...
  'MaxFunEvals', 1600, 'TolX', 1e-12, 'TolFun', 1e-12);
  bestCost = Inf;
  best = [];
  for attempt = 1:settings.iterations
    scale = frequencyScales(1 + mod(attempt - 1, numel(frequencyScales)));
    initial = baseFrequency * scale;
    frequency = abs(fminsearch(@(b) ti92SinusoidalFrequencyCost(b, x, y), ...
    initial, solverOptions));
    [candidate, cost] = ti92SinusoidalLinearFit(frequency, x, y);
    if isfinite(cost) && cost < bestCost
      best = candidate;
      bestCost = cost;
    end
  end
  if isempty(best)
    error('calculator:Ti:regressionConvergenceSinusoidalRegressionDidNot', 'Sinusoidal regression did not converge.');
  end
  coefficients = best;
end

function cost = ti92SinusoidalFrequencyCost(frequency, x, y)
  frequency = abs(frequency);
  if frequency <= eps
    cost = realmax;
    return
  end
  [unused, cost] = ti92SinusoidalLinearFit(frequency, x, y);
end

function [coefficients, cost] = ti92SinusoidalLinearFit(frequency, x, y)
  design = [sin(frequency * x(:)), cos(frequency * x(:)), ones(numel(x), 1)];
  linear = design \ y(:);
  amplitude = hypot(linear(1), linear(2));
  phase = atan2(linear(2), linear(1));
  coefficients = [amplitude; frequency; phase; linear(3)];
  residual = y(:) - design * linear;
  cost = sum(residual.^2);
end

function frequency = ti92SinusoidalFrequencySeed(x, y, period)
  if ~isempty(period)
    frequency = 2 * pi / period;
    return
  end
  [sortedX, order] = sort(x(:));
  sortedY = y(order) - mean(y);
  spacing = diff(sortedX);
  typicalSpacing = median(spacing);
  regular = typicalSpacing > 0 && ...
  max(abs(spacing - typicalSpacing)) <= 0.05 * typicalSpacing;
  if regular && numel(sortedX) >= 6
    spectrum = abs(fft(sortedY));
    last = floor(numel(sortedX) / 2);
    [unused, peak] = max(spectrum(2:last));
    frequency = 2 * pi * peak / (numel(sortedX) * typicalSpacing);
  else
    frequency = 2 * pi / (max(sortedX) - min(sortedX));
  end
end
%=============================================================================
