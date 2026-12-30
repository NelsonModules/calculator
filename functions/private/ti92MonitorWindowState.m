%=============================================================================
function ti92MonitorWindowState(monitor, event, fig)
  if isempty(fig) || ~isgraphics(fig)
    ti92StopTimer(monitor);
    return
  end
  state = fig.UserData;
  position = fig.Position;
  sizeChanged = ~isfield(state.layout, 'LastReportedWindowPosition') || ...
    any(abs(position(3:4) - ...
    state.layout.LastReportedWindowPosition(3:4)) > 0.5);
  state.layout.LastReportedWindowPosition = position;
  fig.UserData = state;
  if isprop(fig, 'WindowState') && strcmp(fig.WindowState, 'maximized')
    fig.WindowState = 'normal';
    sizeChanged = true;
  end
  if sizeChanged
    callback = fig.SizeChangedFcn;
    if ~isempty(callback)
      feval(callback, fig, []);
    end
  end
end
%=============================================================================
