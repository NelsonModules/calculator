%=============================================================================
function monitor = ti92CreateWindowStateMonitor(fig)
  monitor = timer('ExecutionMode', 'fixedSpacing', 'Period', 0.05, ...
  'ObjectVisibility', 'off', 'Tag', 'ti92WindowStateMonitor', ...
  'TimerFcn', {@ti92SafeTimerCallback, @ti92MonitorWindowState, fig});
  start(monitor);
end
%=============================================================================
