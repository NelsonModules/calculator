%=============================================================================
function ti92WindowSizeChanged(source, event)
  if isempty(source) || ~isgraphics(source)
    return
  end
  state = source.UserData;
  if ~isstruct(state) || ~isfield(state, 'layout')
    return
  end
  if isfield(state.layout, 'ResizeBusy') && state.layout.ResizeBusy
    return
  end
  state.layout.ResizeBusy = true;
  source.UserData = state;
  if isprop(source, 'WindowState') && strcmp(source.WindowState, 'maximized')
    source.WindowState = 'normal';
  end
  reported = source.Position;
  state.layout.LastReportedWindowPosition = reported;
  [logicalSize, state] = ti92LogicalWindowSize(state, source);
  target = [reported(1:2) logicalSize];
  if isfield(state.layout, 'DesignSize')
    designSize = ti92WindowDesignSize(state);
    target = ti92FitPositionToScreen(target, designSize);
  else
    target = ti92ConstrainWindowPosition(target);
  end
  reportedTarget = target;
  if strcmp(source.Visible, 'on') && ...
      isfield(state.layout, 'WindowReportsScaled') && ...
      state.layout.WindowReportsScaled
    reportedTarget(3:4) = target(3:4) / state.layout.RenderScaleFactor;
  end
  if any(abs(reported - reportedTarget) > 0.5)
    source . Position = reportedTarget;
  end
  state = source.UserData;
  if isfield(state.layout, 'WindowLayout')
    renderSize = target(3:4);
    if isfield(state.layout, 'RenderScaleFactor')
      renderSize = renderSize * state.layout.RenderScaleFactor;
    end
    state.controls.root.Position = [0 0 renderSize];
    state.layout.PendingWindowSize = target(3:4);
  end
  state.layout.ResizeBusy = false;
  source.UserData = state;
  if strcmp(source.Visible, 'off')
    ti92CommitWindowResize([], [], source);
    return
  end
  ti92RestartWindowResizeTimer(source);
end
%=============================================================================
