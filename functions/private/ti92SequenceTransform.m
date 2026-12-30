%=============================================================================
function result = ti92SequenceTransform(nValues, yValues, operation, parameter)
  nValues = nValues(:);
  yValues = yValues(:);
  operation = char(operation);
  if strcmp(operation, 'Terms')
    result = [nValues yValues];
  elseif strcmp(operation, 'Partial sums')
    result = [nValues cumsum(yValues)];
  elseif strcmp(operation, 'Partial products')
    values = cumprod(yValues);
    ti92RequireFiniteSequence(values);
    result = [nValues values];
  elseif strcmp(operation, 'First differences')
    result = [nValues(2:end) diff(yValues)];
  elseif strcmp(operation, 'Second differences')
    result = [nValues(3:end) diff(yValues, 2)];
  elseif strcmp(operation, 'Ratios')
    result = ti92SequenceRatios(nValues, yValues);
  elseif strcmp(operation, 'Running mean')
    result = [nValues cumsum(yValues) ./ (1:numel(yValues)).'];
  elseif any(strcmp(operation, {'Statistics', 'Monotonicity', ...
      'Limit estimate', 'Aitken limit', 'Infinite sum estimate'}))
    result = ti92SequenceDiagnostics(nValues, yValues, operation);
  elseif any(strcmp(operation, {'Linear recurrence fit', 'Polynomial model', ...
      'Arithmetic model', 'Geometric model'}))
    result = ti92SequenceModels(nValues, yValues, operation, parameter);
  elseif strcmp(operation, 'Find first >= target')
    index = find(yValues >= parameter, 1);
    result = ti92SequenceFoundTerm(index, nValues, yValues);
  elseif strcmp(operation, 'Find nearest target')
    [unused, index] = min(abs(yValues - parameter));
    result = [nValues(index) yValues(index)];
  else
    error('calculator:Ti:sequenceOperation', 'Unknown sequence operation.');
  end
end

function result = ti92SequenceRatios(nValues, yValues)
  denominator = yValues(1:end - 1);
  ratios = NaN(size(denominator));
  valid = denominator ~= 0;
  ratios(valid) = yValues(find(valid) + 1) ./ denominator(valid);
  result = [nValues(2:end) ratios];
end

function result = ti92SequenceFoundTerm(index, nValues, yValues)
  if isempty(index)
    error('calculator:Ti:sequenceSearch', 'No sequence term satisfies the target.');
  end
  result = [nValues(index) yValues(index)];
end

function ti92RequireFiniteSequence(values)
  if any(~isfinite(values))
    error('calculator:Ti:sequenceOverflow', 'The sequence result overflowed.');
  end
end
%=============================================================================
