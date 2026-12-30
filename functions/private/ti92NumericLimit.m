%=============================================================================
function result = ti92NumericLimit(fn, point, direction)
  scales = 10 .^ (-(3:10));
  values = fn(point + direction .* scales .* max(1, abs(point)));
  finiteValues = values(isfinite(values));
  if isempty(finiteValues)
    error('calculator:Ti:limit', 'No finite values approach the selected point.');
  end
  result = finiteValues(end);
end
%=============================================================================
