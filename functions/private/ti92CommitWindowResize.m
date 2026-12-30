%=============================================================================
function ti92CommitWindowResize(resizeTimer, event, fig)
  if isempty(fig) || ~isgraphics(fig)
    ti92DeleteWindowResizeTimer(resizeTimer);
    return
  end
  state = fig.UserData;
  state.layout.ResizeTimer = [];
  state.layout.ResizeBusy = true;
  fig.UserData = state;
  [windowSize, state] = ti92LogicalWindowSize(state, fig);
  if isfield(state.layout, 'PendingWindowSize')
    windowSize = state.layout.PendingWindowSize;
  end
  scale = min(windowSize ./ ti92WindowDesignSize(state));
  state = ti92ApplyWindowScale(state, scale);
  if isfield(state, 'splitOpen') && state.splitOpen
    state = ti92LayoutSplitScreen(state);
  end
  state.layout.ResizeBusy = false;
  if isfield(state.layout, 'PendingWindowSize')
    state.layout = rmfield(state.layout, 'PendingWindowSize');
  end
  fig.UserData = state;
  ti92DeleteWindowResizeTimer(resizeTimer);
end

function ti92DeleteWindowResizeTimer(resizeTimer)
  ti92StopTimer(resizeTimer);
end
%=============================================================================
