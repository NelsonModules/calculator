%=============================================================================
function state = ti92EnsureStatisticsState(state)
  if ~isfield(state, 'statPlots')
    state.statPlots = ti92DefaultStatPlots();
  end
  if ~isfield(state, 'lastStatisticsText')
    state.lastStatisticsText = '';
  end
  if ~isfield(state, 'lastStatisticsResult')
    state.lastStatisticsResult = [];
  end
  if ~isfield(state, 'lastStatisticsValid')
    state.lastStatisticsValid = false;
  end
end
%=============================================================================
