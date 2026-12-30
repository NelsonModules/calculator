%=============================================================================
function ti92CleanupApp(state)
  if ~isstruct(state) || ~isfield(state, 'controls')
    return
  end
  ti92CleanupTimers(state);
  ti92CleanupPlotMonitors(state.controls);
  ti92CleanupPlotWindows(state.controls);
  ti92CleanupPlotFiles(state);
end

function ti92CleanupTimers(state)
  if ~isfield(state, 'layout')
    return
  end
  names = {'ResizeTimer', 'WindowStateTimer'};
  for k = 1:numel(names)
    if isfield(state.layout, names{k})
      try
        ti92StopTimer(state.layout.(names{k}));
      catch
      end
    end
  end
end

function ti92CleanupPlotMonitors(controls)
  names = {'graphViewerMonitorTimer', 'surfaceViewerMonitorTimer', ...
    'statisticsViewerMonitorTimer'};
  for k = 1:numel(names)
    if isfield(controls, names{k})
      try
        ti92StopTimer(controls.(names{k}));
      catch
      end
    end
  end
end

function ti92CleanupPlotWindows(controls)
  names = {'graphFigure', 'graphRenderFigure', 'surfaceFigure', ...
    'surfaceRenderFigure', 'statisticsFigure', 'statisticsRenderFigure'};
  for k = 1:numel(names)
    name = names{k};
    if isfield(controls, name) && ~isempty(controls.(name))
      try
        if isgraphics(controls.(name))
          ti92StopPlotViewerTimer(controls.(name));
          delete(controls.(name));
        end
      catch
      end
    end
  end
end

function ti92CleanupPlotFiles(state)
  names = {'graphRenderFile', 'surfaceRenderFile', 'statisticsRenderFile'};
  tempRoot = ti92TempDirectory();
  normalizedRoot = lower(strrep(tempRoot, char(92), '/'));
  for k = 1:numel(names)
    name = names{k};
    if isfield(state, name)
      try
        filename = state.(name);
        normalizedFile = lower(strrep(filename, char(92), '/'));
        insideTemp = startsWith(normalizedFile, [normalizedRoot '/']);
        if insideTemp && isfile(filename)
          delete(filename);
        end
      catch
      end
    end
  end
end
%=============================================================================
