%=============================================================================
function [x, y] = ti92PrepareStatisticsData(xText, yText, frequencyText, maskText, mode)
  x = eval(char(xText));
  y = eval(char(yText));
  x = x(:);
  y = y(:);
  if strcmp(mode, 'pair')
    if numel(x) ~= numel(y)
      error('calculator:Ti:dataSizeXYHaveSame2', 'X and Y must have the same length.');
    end
    count = numel(y);
  elseif strcmp(mode, 'x')
    count = numel(x);
  else
    count = numel(y);
  end
  frequencies = ti92StatisticsFrequencies(frequencyText, count);
  mask = ti92StatisticsMask(maskText, count);
  expanded = ti92ExpandStatisticsIndices(frequencies, mask);
  if strcmp(mode, 'pair')
    x = x(expanded);
    y = y(expanded);
  elseif strcmp(mode, 'x')
    x = x(expanded);
  else
    y = y(expanded);
  end
end

function frequencies = ti92StatisticsFrequencies(text, count)
  frequencies = eval(char(text));
  if isempty(frequencies)
    frequencies = ones(count, 1);
    return
  end
  frequencies = frequencies(:);
  if ~isnumeric(frequencies) || numel(frequencies) ~= count || ...
      any(~isfinite(frequencies)) || any(frequencies < 0) || ...
      any(frequencies ~= round(frequencies))
    error('calculator:Ti:statisticsFrequency', 'Frequencies must be nonnegative integers matching the data length.');
  end
end

function mask = ti92StatisticsMask(text, count)
  mask = eval(char(text));
  if isempty(mask)
    mask = true(count, 1);
    return
  end
  mask = mask(:);
  if numel(mask) ~= count || (~islogical(mask) && any(mask ~= 0 & mask ~= 1))
    error('calculator:Ti:statisticsMask', 'Category mask must be logical and match the data length.');
  end
  mask = logical(mask);
end

function expanded = ti92ExpandStatisticsIndices(frequencies, mask)
  total = sum(frequencies(mask));
  if total < 1
    error('calculator:Ti:emptyDataFrequencyCategoryOptionsSelect', 'Frequency and category options select no data.');
  end
  if total > 100000
    error('calculator:Ti:statisticsTooLarge', 'Expanded statistics data is limited to 100000 observations.');
  end
  expanded = zeros(total, 1);
  offset = 0;
  for k = 1:numel(frequencies)
    repetitions = frequencies(k) * mask(k);
    if repetitions > 0
      expanded(offset + (1:repetitions)) = k;
      offset = offset + repetitions;
    end
  end
end
%=============================================================================
