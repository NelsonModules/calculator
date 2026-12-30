%=============================================================================
function state = ti92StoreRegressionVariables(state, command, result, ...
    xText, yText, frequencyText, maskText)
  command = ti92RegressionCommandId(command);
  [x, y] = ti92PrepareStatisticsData( ...
  xText, yText, frequencyText, maskText, 'pair');
  coefficients = result(1:end - 1)';
  equation = ti92RegressionFunction(command, coefficients);
  fitted = equation(x);
  correlation = corrcoef(x, y);
  names = {'regCoef', 'regeq', 'r2', 'resid', 'nStat', ...
  'xbar', 'ybar', 'sumx', 'sumy', 'sumx2', 'sumy2', 'sumxy', ...
  'sx', 'sy', 'sigmax', 'sigmay', 'minX', 'maxX', 'minY', 'maxY'};
  values = {coefficients, equation, result(end), y - fitted, numel(x), ...
  mean(x), mean(y), sum(x), sum(y), sum(x.^2), sum(y.^2), sum(x .* y), ...
  std(x), std(y), sqrt(mean((x - mean(x)).^2)), ...
  sqrt(mean((y - mean(y)).^2)), min(x), max(x), min(y), max(y)};
  for k = 1:numel(names)
    assignin('base', names{k}, values{k});
  end
  ti92ClearRegressionSpecificVariables();
  if strcmp(command, 'linear')
    assignin('base', 'corr', correlation(1, 2));
  elseif strcmp(command, 'medianmedian')
    [unused, points] = ti92MedianMedianFit(x, y);
    pointNames = {'medx1', 'medy1', 'medx2', 'medy2', 'medx3', 'medy3'};
    pointValues = num2cell(reshape(points', 1, []));
    for k = 1:numel(pointNames)
      assignin('base', pointNames{k}, pointValues{k});
    end
  end
  state = ti92RefreshVariableControls(state, 'regCoef', ...
  'Regression variables updated.');
end

function ti92ClearRegressionSpecificVariables()
  evalin('base', ['clear(''corr'', ''medx1'', ''medy1'', ''medx2'', ', ...
  '''medy2'', ''medx3'', ''medy3'')']);
end
%=============================================================================
