%=============================================================================
function ti92RequireCalculusRange(lower, upper)
  if ~isscalar(lower) || ~isscalar(upper) || upper <= lower
    error('calculator:Ti:calculusRangeUpperRangeValueGreater', 'Upper range value must be greater than the lower value.');
  end
end
%=============================================================================
