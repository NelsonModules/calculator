%=============================================================================
function result = ti92SequenceDiagnostics(nValues, yValues, operation)
  if strcmp(operation, 'Statistics')
    result = struct('count', numel(yValues), 'minimum', min(yValues), ...
    'maximum', max(yValues), 'mean', mean(yValues), ...
    'median', median(yValues), 'standardDeviation', std(yValues));
  elseif strcmp(operation, 'Monotonicity')
    result = ti92SequenceMonotonicity(yValues);
  elseif strcmp(operation, 'Limit estimate')
    result = ti92SequenceLimitEstimate(nValues, yValues);
  elseif strcmp(operation, 'Aitken limit')
    result = ti92SequenceAitken(yValues);
  else
    result = ti92SequenceInfiniteSum(yValues);
  end
end

function description = ti92SequenceMonotonicity(values)
  differences = diff(values);
  if isempty(differences) || all(differences == 0)
    description = 'Constant';
  elseif all(differences > 0)
    description = 'Strictly increasing';
  elseif all(differences < 0)
    description = 'Strictly decreasing';
  elseif all(differences >= 0)
    description = 'Nondecreasing';
  elseif all(differences <= 0)
    description = 'Nonincreasing';
  else
    description = 'Not monotonic';
  end
end

function result = ti92SequenceLimitEstimate(nValues, values)
  count = min(8, numel(values));
  if count < 3
    error('calculator:Ti:sequenceLimitAtLeastThreeTerms', 'At least three terms are required.');
  end
  tail = values(end - count + 1:end);
  indices = nValues(end - count + 1:end);
  coefficients = polyfit(indices, tail, 1);
  spread = max(tail) - min(tail);
  scale = max(1, max(abs(tail)));
  result = struct('estimate', tail(end), 'tailSpread', spread, ...
  'tailSlope', coefficients(1), ...
  'converged', spread <= 1e-6 * scale && abs(coefficients(1)) <= 1e-7 * scale);
end

function value = ti92SequenceAitken(values)
  if numel(values) < 3
    error('calculator:Ti:sequenceLimitAtLeastThreeTerms', 'At least three terms are required.');
  end
  triple = values(end - 2:end);
  denominator = triple(3) - 2 * triple(2) + triple(1);
  tolerance = eps * max(1, max(abs(triple)));
  if abs(denominator) <= tolerance
    error('calculator:Ti:sequenceLimitAitkenAccelerationSingular', 'Aitken acceleration is singular.');
  end
  value = triple(1) - (triple(2) - triple(1)) ^ 2 / denominator;
end

function value = ti92SequenceInfiniteSum(values)
  if numel(values) < 4
    error('calculator:Ti:sequenceSeriesAtLeastFourTerms', 'At least four terms are required.');
  end
  previous = values(end - 3:end - 1);
  if any(previous == 0)
    error('calculator:Ti:sequenceSeriesStableNonzeroTailRequired', 'A stable nonzero tail is required.');
  end
  ratios = values(end - 2:end) ./ previous;
  ratio = median(ratios);
  if abs(ratio) >= 1 || max(abs(ratios - ratio)) > 1e-3 * max(1, abs(ratio))
    error('calculator:Ti:sequenceSeriesTailNotConvergentGeometric', 'The tail is not a convergent geometric series.');
  end
  value = sum(values) + values(end) * ratio / (1 - ratio);
end
%=============================================================================
