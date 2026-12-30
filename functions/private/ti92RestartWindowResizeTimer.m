%=============================================================================
function ti92RestartWindowResizeTimer(fig)
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  resizeTimer = state.layout.ResizeTimer;
  if ~isempty(resizeTimer) && isvalid(resizeTimer)
    return
  end
  resizeTimer = timer('ExecutionMode', 'singleShot', 'StartDelay', 0.05, ...
  'ObjectVisibility', 'off', 'Tag', 'ti92WindowResizeTimer', ...
  'TimerFcn', {@ti92SafeTimerCallback, @ti92CommitWindowResize, fig});
  state.layout.ResizeTimer = resizeTimer;
  fig.UserData = state;
  start(resizeTimer);
end
%=============================================================================
