%=============================================================================
function [state, refresh, text] = ti92ApplyGraphZoomCommand(state, command)
  refresh = true;
  text = 'Done';
  current = ti92CurrentGraphWindow(state);
  if strcmp(command, 'zoomsto')
    state.graphZoomStored = current;
    refresh = false;
    return
  elseif strcmp(command, 'zoomprev')
    [state, target] = ti92RecallZoomWindow(state, 'previous', current);
  elseif strcmp(command, 'zoomrcl')
    [state, target] = ti92RecallZoomWindow(state, 'stored', current);
  else
    target = ti92RequestedGraphWindow(state, command, current);
    state.graphZoomPrevious = current;
  end
  state = ti92SetGraphWindow(state, target);
  if strcmp(command, 'zoomsqr')
    state.controls.graphEqual.Value = true;
  elseif ~any(strcmp(command, {'zoomprev', 'zoomrcl'}))
    state.controls.graphEqual.Value = false;
  end
end

function current = ti92CurrentGraphWindow(state)
  c = state.controls;
  current = [c.xMin.Value c.xMax.Value c.yMin.Value c.yMax.Value];
end

function [state, target] = ti92RecallZoomWindow(state, kind, current)
  if strcmp(kind, 'previous')
    target = state.graphZoomPrevious;
  else
    target = state.graphZoomStored;
  end
  if isempty(target)
    error('calculator:Ti:graphZoomMemory', 'No %s zoom window is stored.', kind);
  end
  state.graphZoomPrevious = current;
end

function target = ti92RequestedGraphWindow(state, command, current)
  if strcmp(command, 'zoomstd')
    target = [-10 10 -10 10];
  elseif strcmp(command, 'zoomtrig')
    target = [-2 * pi 2 * pi -4 4];
  elseif strcmp(command, 'zoomdec')
    target = [-11.9 11.9 -5.1 5.1];
  elseif strcmp(command, 'zoomint')
    target = [-119 119 -51 51];
  elseif strcmp(command, 'zoomfit')
    target = ti92FitGraphWindow(state, current);
  elseif strcmp(command, 'zoomdata')
    target = ti92DataGraphWindow(state);
  elseif any(strcmp(command, {'zoomin', 'zoomout'}))
    factorX = 1 / state.graphEnvironment.xfact;
    factorY = 1 / state.graphEnvironment.yfact;
    if strcmp(command, 'zoomout')
      factorX = state.graphEnvironment.xfact;
      factorY = state.graphEnvironment.yfact;
    end
    centerX = state.controls.graphAnalysisX.Value;
    centerY = mean(current(3:4));
    halfX = diff(current(1:2)) * factorX / 2;
    halfY = diff(current(3:4)) * factorY / 2;
    target = [centerX - halfX centerX + halfX centerY - halfY centerY + halfY];
  else
    target = current;
  end
end

function target = ti92FitGraphWindow(state, current)
  [state, expressions] = ti92PrepareGraphSeries(state);
  x = linspace(current(1), current(2), 800);
  values = [];
  for k = 1:numel(expressions)
    y = ti92GraphSampleValues(expressions{k}, x);
    values = [values y(isfinite(y))];
  end
  if isempty(values)
    error('calculator:Ti:graphZoomFit', 'No finite graph values are available.');
  end
  limits = ti92PaddedLimits(values);
  target = [current(1:2) limits];
end

function target = ti92DataGraphWindow(state)
  data = state.controls.dataTable.Data;
  if ~isnumeric(data) || size(data, 2) < 2 || isempty(data)
    error('calculator:Ti:graphZoomDataDataMatrixContainAt', 'Data/Matrix must contain at least two numeric columns.');
  end
  target = [ti92PaddedLimits(data(:, 1)) ti92PaddedLimits(data(:, 2))];
end

function limits = ti92PaddedLimits(values)
  values = values(isfinite(values));
  if isempty(values)
    error('calculator:Ti:graphZoomDataDataDoesNotContain', 'Data does not contain finite values.');
  end
  limits = [min(values) max(values)];
  span = diff(limits);
  if span == 0
    span = max(1, abs(limits(1)));
  end
  limits = limits + [-1 1] * 0.08 * span;
end

function state = ti92SetGraphWindow(state, target)
  state.controls.xMin.Value = target(1);
  state.controls.xMax.Value = target(2);
  state.controls.yMin.Value = target(3);
  state.controls.yMax.Value = target(4);
end
%=============================================================================
