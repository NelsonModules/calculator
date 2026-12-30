%=============================================================================
function [ok, text, result] = ...
  ti92StatisticsCalculate(xText, yText, command, frequencyText, maskText, options)
  result = [];
  try
    if nargin < 4
      frequencyText = '[]';
    end
    if nargin < 5
      maskText = '[]';
    end
    if nargin < 6
      options = struct();
    end
    command = lower(char(command));
    if strcmp(command, 'summary')
      [x, y] = ti92PrepareStatisticsData( ...
      xText, yText, frequencyText, maskText, 'y');
      if isempty(y)
        error('calculator:Ti:emptyDataYDataCannotEmpty', 'Y data cannot be empty.');
      end
      [text, result] = ti92OneVariableStatistics(y);
    else
      [x, y] = ti92PrepareStatisticsData( ...
      xText, yText, frequencyText, maskText, 'pair');
      [text, result] = ti92CalculateRegression(x, y, command, options);
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function [text, result] = ti92OneVariableStatistics(y)
  quartiles = quantile(y, [0.25 0.75]);
  populationStd = sqrt(mean((y - mean(y)).^2));
  result = [numel(y), mean(y), median(y), quartiles(:)', std(y), ...
  populationStd, sum(y), sum(y.^2), min(y), max(y)];
  text = sprintf(['n = %d\nmean = %.12g\nmedian = %.12g\nQ1 = %.12g\n', ...
  'Q3 = %.12g\nSx = %.12g\nsigma = %.12g\nsum = %.12g\n', ...
  'sum squares = %.12g\nmin = %.12g\nmax = %.12g'], result);
end
%=============================================================================
