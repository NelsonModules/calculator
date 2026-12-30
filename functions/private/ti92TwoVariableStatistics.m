%=============================================================================
function [ok, text, result] = ...
    ti92TwoVariableStatistics(xText, yText, frequencyText, maskText)
  result = [];
  try
    [x, y] = ti92PrepareStatisticsData( ...
    xText, yText, frequencyText, maskText, 'pair');
    if numel(x) < 2
      error('calculator:Ti:dataSizeTwovarRequiresAtLeast', 'TwoVar requires at least two paired observations.');
    end
    coefficients = corrcoef(x, y);
    correlation = coefficients(1, 2);
    result = [numel(x), mean(x), mean(y), std(x), std(y), ...
    sum(x), sum(y), sum(x.^2), sum(y.^2), sum(x .* y), ...
    min(x), max(x), min(y), max(y), correlation];
    text = sprintf(['n = %d\nmean x = %.12g\nmean y = %.12g\n', ...
    'Sx = %.12g\nSy = %.12g\nsum x = %.12g\nsum y = %.12g\n', ...
    'sum x^2 = %.12g\nsum y^2 = %.12g\nsum xy = %.12g\n', ...
    'min x = %.12g\nmax x = %.12g\nmin y = %.12g\nmax y = %.12g\nr = %.12g'], ...
    result);
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
