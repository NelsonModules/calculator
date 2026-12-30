%=============================================================================
function roots = ti92CalculusRoots(fn, lower, upper, count)
  count = ti92CalculusCount(count, 20, 5000, 'Search points');
  samples = linspace(lower, upper, count);
  values = fn(samples);
  if ~isreal(values) || numel(values) ~= count
    error('calculator:Ti:calculusRoots', 'Root search requires a real scalar-valued expression.');
  end
  scale = max(1, max(abs(values)));
  roots = samples(abs(values) <= 1e-10 * scale);
  for k = 1:count - 1
    if values(k) * values(k + 1) < 0
      root = fzero(fn, [samples(k) samples(k + 1)]);
      roots(end + 1) = ti92RefineRoot(fn, root, 2);
    end
  end
  if isempty(roots)
    roots = zeros(0, 1);
  else
    tolerance = max(1e-9, (upper - lower) / count * 1e-4);
    roots = ti92UniqueTolerance(sort(roots(:)), tolerance);
  end
end

function values = ti92UniqueTolerance(values, tolerance)
  uniqueValues = values(1);
  for k = 2:numel(values)
    if abs(values(k) - uniqueValues(end)) > tolerance
      uniqueValues(end + 1, 1) = values(k);
    end
  end
  values = uniqueValues;
end
%=============================================================================
