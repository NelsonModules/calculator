%=============================================================================
function crossings = ti92OdeCrossings(tValues, yValues, component, target)
  component = ti92OdeComponentIndex(component, size(yValues, 2));
  values = yValues(:, component) - target;
  crossings = [];
  for k = 1:numel(values) - 1
    if values(k) == 0
      crossings(end + 1, 1) = tValues(k);
    elseif values(k) * values(k + 1) < 0
      weight = abs(values(k)) / (abs(values(k)) + abs(values(k + 1)));
      crossings(end + 1, 1) = tValues(k) + weight * (tValues(k + 1) - tValues(k));
    end
  end
  if values(end) == 0
    crossings(end + 1, 1) = tValues(end);
  end
  if ~isempty(crossings)
    crossings = unique(crossings);
  end
end
%=============================================================================
