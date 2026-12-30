%=============================================================================
function [ok, text, nValues, yValues] = ti92SequenceData( ...
  expression, initialText, first, last)
  nValues = [];
  yValues = [];
  try
    if ~isscalar(first) || ~isscalar(last) || first ~= fix(first) || ...
      last ~= fix(last) || last < first
      error('calculator:Ti:sequenceRangeSequenceBoundsIntegersEnd', 'Sequence bounds must be integers with the end not below the start.');
    end
    if last - first > 5000
      error('calculator:Ti:sequenceRangeSequenceLimited5001Values', 'A sequence is limited to 5001 values.');
    end
    nValues = first:last;
    expression = char(expression);
    if contains(expression, 'u(')
      initial = eval(char(initialText));
      if ~isnumeric(initial) || ~isvector(initial) || isempty(initial) || ...
        any(~isfinite(initial))
        error('calculator:Ti:sequenceInitial', 'Initial sequence values must be a finite numeric vector.');
      end
      initial = initial(:).';
      count = min(numel(initial), numel(nValues));
      yValues = zeros(size(nValues));
      yValues(1:count) = initial(1:count);
      for k = count + 1:numel(nValues)
        n = nValues(k);
        u = @(index) ti92SequenceLookup(index, first, yValues, k - 1);
        value = eval(expression);
        if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
          error('calculator:Ti:sequenceValue', 'A recurrence must return one finite numeric value.');
        end
        yValues(k) = value;
      end
    else
      n = nValues;
      yValues = eval(expression);
      if isscalar(yValues)
        yValues = repmat(yValues, size(nValues));
      end
      if ~isnumeric(yValues) || numel(yValues) ~= numel(nValues)
        error('calculator:Ti:sequenceSize', 'A sequence expression must return one value per index.');
      end
      yValues = reshape(yValues, size(nValues));
    end
    text = ['Sequence generated: ', num2str(numel(nValues)), ' values.'];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function value = ti92SequenceLookup(index, first, values, availableCount)
  if ~isscalar(index) || index ~= fix(index)
    error('calculator:Ti:sequenceIndexSequenceIndicesIntegers', 'Sequence indices must be integers.');
  end
  position = index - first + 1;
  if position < 1 || position > availableCount
    error('calculator:Ti:sequenceIndexRecurrenceReferencedUnavailableSequence', 'A recurrence referenced an unavailable sequence value.');
  end
  value = values(position);
end
%=============================================================================
