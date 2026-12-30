%=============================================================================
function [ok, text, result] = ti92ListCalculate(aText, bText, operation, parameterText)
  result = [];
  try
    operation = char(operation);
    a = ti92ListInput(aText, 'List A');
    if ti92ListOperationNeedsB(operation)
      b = ti92ListInput(bText, 'List B');
    else
      b = [];
    end
    if strcmp(operation, 'Summary')
      ti92RequireRealList(a, operation);
      quartiles = quantile(a, [0.25 0.75]);
      result = [numel(a), mean(a), median(a), std(a), min(a), ...
      quartiles(1), quartiles(2), max(a), sum(a), sum(a.^2)];
      text = sprintf(['n = %d\nmean = %.12g\nmedian = %.12g\nSx = %.12g\n', ...
      'min = %.12g\nQ1 = %.12g\nQ3 = %.12g\nmax = %.12g\n', ...
      'sum = %.12g\nsum squares = %.12g'], result);
    elseif strcmp(operation, 'Sort ascending')
      result = sort(a);
    elseif strcmp(operation, 'Sort descending')
      result = fliplr(sort(a));
    elseif strcmp(operation, 'Cumulative sum')
      result = cumsum(a);
    elseif strcmp(operation, 'Cumulative product')
      result = cumprod(a);
    elseif strcmp(operation, 'Differences')
      ti92RequireListCount(a, 2, operation);
      result = diff(a);
    elseif strcmp(operation, 'Percent change')
      ti92RequireListCount(a, 2, operation);
      if any(a(1:end - 1) == 0)
        error('calculator:Ti:listDivision', 'Percent change cannot divide by zero.');
      end
      result = 100 .* diff(a) ./ a(1:end - 1);
    elseif strcmp(operation, 'Unique counts')
      result = ti92ListUniqueCounts(a);
    elseif strcmp(operation, 'Reverse')
      result = fliplr(a);
    elseif strcmp(operation, 'Rotate')
      shift = ti92ListIntegerParameter(parameterText, 'Rotation');
      result = circshift(a, [0 shift]);
    elseif strcmp(operation, 'Shift with zeros')
      shift = ti92ListIntegerParameter(parameterText, 'Shift');
      result = ti92ListShift(a, shift);
    elseif strcmp(operation, 'Dot product')
      ti92RequireEqualLists(a, b, operation);
      result = dot(a, b);
    elseif strcmp(operation, 'Cross product')
      if numel(a) ~= 3 || numel(b) ~= 3
        error('calculator:Ti:listSizeCrossProductRequiresTwo', 'Cross product requires two lists of length 3.');
      end
      result = cross(a, b);
    elseif strcmp(operation, 'Correlation')
      result = ti92ListCorrelation(a, b);
    elseif strcmp(operation, 'Linear interpolation')
      result = ti92ListInterpolate(a, b, parameterText);
    elseif strcmp(operation, 'Map expression')
      result = ti92ListMap(a, parameterText, false);
    elseif strcmp(operation, 'Filter expression')
      result = ti92ListMap(a, parameterText, true);
    elseif strcmp(operation, 'Moving mean')
      result = ti92ListMoving(a, parameterText, false);
    elseif strcmp(operation, 'Moving median')
      result = ti92ListMoving(a, parameterText, true);
    elseif strcmp(operation, 'Normalize')
      deviation = std(a);
      if deviation == 0
        error('calculator:Ti:listConstantConstantListCannotNormalized', 'A constant list cannot be normalized.');
      end
      result = (a - mean(a)) ./ deviation;
    elseif strcmp(operation, 'Rank values')
      ti92RequireRealList(a, operation);
      result = ti92ListRanks(a);
    elseif strcmp(operation, 'Augment')
      result = [a b];
    elseif strcmp(operation, 'Union')
      result = reshape(union(a, b), 1, []);
    elseif strcmp(operation, 'Intersection')
      result = reshape(intersect(a, b), 1, []);
    elseif strcmp(operation, 'A without B')
      result = reshape(setdiff(a, b), 1, []);
    else
      error('calculator:Ti:listCommand', 'Unknown list operation: %s', operation);
    end
    if ~strcmp(operation, 'Summary')
      text = [operation, ':', sprintf('\n'), ti92FormatValue(result)];
    end
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function value = ti92ListInput(text, name)
  value = evalin('base', char(text));
  if ~isnumeric(value) || ~isvector(value) || isempty(value) || any(~isfinite(value))
    error('calculator:Ti:listValue', '%s must be a finite numeric list.', name);
  end
  value = reshape(value, 1, []);
end

function value = ti92ListOperationNeedsB(operation)
  value = any(strcmp(operation, {'Dot product', 'Cross product', 'Correlation', ...
  'Linear interpolation', 'Augment', 'Union', 'Intersection', 'A without B'}));
end

function ti92RequireEqualLists(a, b, operation)
  if numel(a) ~= numel(b)
    error('calculator:Ti:listSizeSRequiresListsEqual', '%s requires lists of equal length.', operation);
  end
end

function ti92RequireRealList(a, operation)
  if ~isreal(a)
    error('calculator:Ti:listReal', '%s requires a real list.', operation);
  end
end

function ti92RequireListCount(a, minimum, operation)
  if numel(a) < minimum
    error('calculator:Ti:listSizeSRequiresAtLeast', '%s requires at least %s values.', operation, num2str(minimum));
  end
end

function result = ti92ListUniqueCounts(a)
  values = reshape(unique(a), 1, []);
  counts = zeros(size(values));
  for k = 1:numel(values)
    counts(k) = sum(a == values(k));
  end
  result = [values(:) counts(:)];
end

function value = ti92ListIntegerParameter(text, name)
  value = evalin('base', char(text));
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || value ~= fix(value)
    error('calculator:Ti:listParameter', '%s must be one finite integer.', name);
  end
end

function result = ti92ListShift(a, shift)
  count = numel(a);
  shift = max(-count, min(count, shift));
  if shift >= 0
    result = [zeros(1, shift) a(1:count - shift)];
  else
    amount = -shift;
    result = [a(amount + 1:end) zeros(1, amount)];
  end
end

function result = ti92ListCorrelation(a, b)
  ti92RequireEqualLists(a, b, 'Correlation');
  if numel(a) < 2 || ~isreal(a) || ~isreal(b)
    error('calculator:Ti:listCorrelation', 'Correlation requires two real lists with at least two values.');
  end
  centeredA = a - mean(a);
  centeredB = b - mean(b);
  denominator = sqrt(sum(centeredA.^2) * sum(centeredB.^2));
  if denominator == 0
    error('calculator:Ti:listConstantCorrelationUndefinedConstantList', 'Correlation is undefined for a constant list.');
  end
  result = sum(centeredA .* centeredB) / denominator;
end

function result = ti92ListInterpolate(a, b, queryText)
  ti92RequireEqualLists(a, b, 'Linear interpolation');
  if numel(a) < 2 || ~isreal(a) || ~isreal(b)
    error('calculator:Ti:listInterpolationInterpolationRequiresTwoReal', 'Interpolation requires two real lists with at least two values.');
  end
  query = evalin('base', char(queryText));
  if ~isnumeric(query) || ~isreal(query) || any(~isfinite(query))
    error('calculator:Ti:listInterpolationQueryValuesFiniteReal', 'Query values must be finite and real.');
  end
  [sortedA, order] = sort(a);
  sortedB = b(order);
  if any(diff(sortedA) == 0)
    error('calculator:Ti:listInterpolationInterpolationXValuesUnique', 'Interpolation X values must be unique.');
  end
  if any(query < sortedA(1) | query > sortedA(end))
    error('calculator:Ti:listInterpolationQueryValuesLieInside', 'Query values must lie inside the interpolation range.');
  end
  result = interp1(sortedA, sortedB, query, 'linear');
end

function result = ti92ListMap(a, expressionText, filterMode)
  x = a;
  value = eval(char(expressionText));
  if filterMode
    if ~(islogical(value) || isnumeric(value)) || numel(value) ~= numel(a)
      error('calculator:Ti:listFilterFilterExpressionReturnOne', 'A filter expression must return one logical value per list item.');
    end
    if isnumeric(value) && any(value ~= 0 & value ~= 1)
      error('calculator:Ti:listFilterNumericFilterContainOnly', 'A numeric filter must contain only 0 and 1.');
    end
    result = a(logical(value));
  else
    if ~isnumeric(value) || (~isscalar(value) && numel(value) ~= numel(a)) || ...
      any(~isfinite(value))
      error('calculator:Ti:listMap', 'A map expression must return one numeric value per list item.');
    end
    if isscalar(value)
      value = repmat(value, size(a));
    end
    result = reshape(value, 1, []);
  end
end

function result = ti92ListMoving(a, parameterText, medianMode)
  window = ti92ListIntegerParameter(parameterText, 'Window');
  if window < 1
    error('calculator:Ti:listWindow', 'Moving window size must be positive.');
  end
  result = zeros(size(a));
  left = floor((window - 1) / 2);
  right = ceil((window - 1) / 2);
  for k = 1:numel(a)
    values = a(max(1, k - left):min(numel(a), k + right));
    if medianMode
      result(k) = median(values);
    else
      result(k) = mean(values);
    end
  end
end

function result = ti92ListRanks(a)
  result = zeros(size(a));
  values = unique(a);
  for k = 1:numel(values)
    indices = find(a == values(k));
    lowerCount = sum(a < values(k));
    result(indices) = lowerCount + (numel(indices) + 1) / 2;
  end
end
%=============================================================================
