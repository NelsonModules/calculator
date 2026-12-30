%=============================================================================
function [ok, text, fitted, residuals, curve, x, y, result] = ...
  ti92RegressionFitData(xText, yText, model, frequencyText, maskText)
  fitted = [];
  residuals = [];
  curve = [];
  x = [];
  y = [];
  result = [];
  command = ti92RegressionCommandId(model);
  try
    if nargin < 4
      frequencyText = '[]';
    end
    if nargin < 5
      maskText = '[]';
    end
    [x, y] = ti92PrepareStatisticsData( ...
    xText, yText, frequencyText, maskText, 'pair');
    [ok, text, result] = ti92StatisticsCalculate( ...
    xText, yText, command, frequencyText, maskText);
    if ~ok
      return
    end
    gridX = linspace(min(x), max(x), 400)';
    coefficients = result(1:end - 1);
    if any(strcmp(command, {'logarithmic', 'power'}))
      gridX = gridX(gridX > 0);
    end
    fitted = ti92RegressionEvaluate(command, coefficients, x);
    gridY = ti92RegressionEvaluate(command, coefficients, gridX);
    residuals = y - fitted;
    curve = [gridX, gridY];
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
