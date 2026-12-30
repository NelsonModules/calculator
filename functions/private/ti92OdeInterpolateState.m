%=============================================================================
function result = ti92OdeInterpolateState(tValues, yValues, target)
  if ~isscalar(target) || target < tValues(1) || target > tValues(end)
    error('calculator:Ti:odeAnalysisTime', 'Requested time must be inside the integration interval.');
  end
  exact = find(tValues == target, 1);
  if ~isempty(exact)
    result = yValues(exact, :);
    return
  end
  right = find(tValues > target, 1);
  left = right - 1;
  weight = (target - tValues(left)) / (tValues(right) - tValues(left));
  result = yValues(left, :) + weight * (yValues(right, :) - yValues(left, :));
end
%=============================================================================
