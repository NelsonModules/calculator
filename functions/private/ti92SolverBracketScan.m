%=============================================================================
function intervals = ti92SolverBracketScan(fn, minimum, maximum, count)
  count = ti92SolverCount(count, 20, 5000, 'Scan points');
  xValues = linspace(minimum, maximum, count);
  yValues = ti92SolverSampleValues(fn, xValues);
  intervals = zeros(0, 2);
  for k = 1:count - 1
    if ~isfinite(yValues(k)) || ~isfinite(yValues(k + 1))
      continue
    elseif yValues(k) == 0
      intervals(end + 1, :) = [xValues(k) xValues(k)];
    elseif yValues(k) * yValues(k + 1) < 0
      intervals(end + 1, :) = [xValues(k) xValues(k + 1)];
    end
  end
  if yValues(end) == 0
    intervals(end + 1, :) = [xValues(end) xValues(end)];
  end
end
%=============================================================================
