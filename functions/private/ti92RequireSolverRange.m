%=============================================================================
function ti92RequireSolverRange(minimum, maximum)
  if ~isscalar(minimum) || ~isscalar(maximum) || ...
    ~isfinite(minimum) || ~isfinite(maximum) || maximum <= minimum
    error('calculator:Ti:solverRange', 'Maximum range value must be greater than the minimum.');
  end
end
%=============================================================================
