%=============================================================================
function point = ti92FindGraphExtremum(fn, xmin, xmax, kind)
  x = linspace(xmin, xmax, 2001);
  y = fn(x);
  if ~isnumeric(y) || ~isreal(y) || numel(y) ~= numel(x)
    error('calculator:Ti:graphSizeExpressionReturnOneReal', 'Expression must return one real value per x.');
  end
  y = reshape(y, size(x));
  candidates = find(isfinite(y));
  if isempty(candidates)
    error('calculator:Ti:graphFinite', 'No finite graph values exist in the current window.');
  end
  if strcmp(kind, 'minimum')
    [unused, offset] = min(y(candidates));
    objective = @(value) fn(value);
  else
    [unused, offset] = max(y(candidates));
    objective = @(value) -fn(value);
  end
  index = candidates(offset);
  if index == 1 || index == numel(x)
    location = x(index);
  else
    location = fminbnd(objective, x(index - 1), x(index + 1));
  end
  locations = [location xmin xmax];
  values = fn(locations);
  if strcmp(kind, 'minimum')
    [value, index] = min(values);
  else
    [value, index] = max(values);
  end
  point = [locations(index) value];
end
%=============================================================================
