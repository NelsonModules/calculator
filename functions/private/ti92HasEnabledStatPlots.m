%=============================================================================
function result = ti92HasEnabledStatPlots(state)
  result = false;
  if ~isfield(state, 'statPlots')
    return
  end
  for k = 1:numel(state.statPlots)
    if state.statPlots(k).defined && state.statPlots(k).enabled
      result = true;
      return
    end
  end
end
%=============================================================================
