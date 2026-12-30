%=============================================================================
function rootsFound = ti92SolverRoots(fn, minimum, maximum, count)
  count = ti92SolverCount(count, 20, 5000, 'Search points');
  samples = linspace(minimum, maximum, count);
  values = ti92SolverSampleValues(fn, samples);
  scale = max(1, max(abs(values)));
  rootsFound = samples(abs(values) <= 1e-10 * scale);
  for k = 1:count - 1
    if values(k) * values(k + 1) < 0
      root = fzero(fn, [samples(k) samples(k + 1)]);
      rootsFound(end + 1) = ti92RefineRoot(fn, root, 2);
    end
  end
  if isempty(rootsFound)
    rootsFound = zeros(0, 1);
  else
    tolerance = max(1e-9, (maximum - minimum) / count * 1e-4);
    rootsFound = ti92SolverUniqueRoots(sort(rootsFound(:)), tolerance);
  end
end

function values = ti92SolverUniqueRoots(values, tolerance)
  uniqueValues = values(1);
  for k = 2:numel(values)
    if abs(values(k) - uniqueValues(end)) > tolerance
      uniqueValues(end + 1, 1) = values(k);
    end
  end
  values = uniqueValues;
end
%=============================================================================
