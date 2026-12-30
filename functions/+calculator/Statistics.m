%=============================================================================
function output = Statistics(operation, values, frequencies)
  narginchk(2, 3);
  operation = lower(char(operation));
  if ~any(strcmp(operation, {'stddev', 'variance'}))
    error('calculator:Ti:statisticsOperation', 'Unknown calculator statistics operation.');
  end
  if ~(isnumeric(values) || islogical(values)) || isempty(values) || ...
      ndims(values) > 2
    error('calculator:Ti:statisticsValuesStatisticsValuesNonemptyNumeric', 'Statistics values must be a nonempty numeric list or matrix.');
  end
  vectorInput = isvector(values);
  if vectorInput
    values = values(:);
  end
  if nargin < 3
    frequencies = ones(size(values));
  elseif ~(isnumeric(frequencies) || islogical(frequencies)) || ...
      ~isequal(size(frequencies), size(values))
    if vectorInput && isvector(frequencies) && numel(frequencies) == numel(values)
      frequencies = frequencies(:);
    else
      error('calculator:Ti:statisticsFrequenciesFrequenciesHaveSameSize', 'Frequencies must have the same size as the values.');
    end
  end
  if ~isreal(frequencies) || any(~isfinite(frequencies(:))) || ...
      any(frequencies(:) < 0) || any(frequencies(:) ~= fix(frequencies(:)))
    error('calculator:Ti:statisticsFrequenciesFrequenciesNonnegativeFiniteIntegers', 'Frequencies must be nonnegative finite integers.');
  end
  totals = sum(frequencies, 1);
  if any(totals <= 1)
    error('calculator:Ti:statisticsCountEachSampleContainAt', 'Each sample must contain at least two values including frequencies.');
  end
  means = sum(values .* frequencies, 1) ./ totals;
  centered = values - means;
  output = sum(frequencies .* centered .^ 2, 1) ./ (totals - 1);
  if strcmp(operation, 'stddev')
    output = sqrt(output);
  end
  if vectorInput
    output = output(1);
  end
end
%=============================================================================
