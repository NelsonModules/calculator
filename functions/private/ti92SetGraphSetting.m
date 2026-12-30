%=============================================================================
function [state, previous] = ti92SetGraphSetting(state, mode, setting)
  key = lower(regexprep(char(mode), '\s+', ''));
  requested = lower(regexprep(char(setting), '\s+', ''));
  if strcmp(key, 'coordinates')
    [value, previous] = ti92NamedGraphSetting( ...
    requested, {'rect', 'polar', 'off'}, state.graphEnvironment.coordinateMode);
    state.graphEnvironment.coordinateMode = value;
  elseif strcmp(key, 'graphorder')
    [value, previous] = ti92NamedGraphSetting( ...
    requested, {'seq', 'simul'}, state.graphEnvironment.graphOrder);
    state.graphEnvironment.graphOrder = value;
  elseif any(strcmp(key, {'grid', 'axes', 'labels', 'leadingcursor'}))
    [enabled, previous] = ti92OnOffGraphSetting(state, key, requested);
    state = ti92StoreOnOffGraphSetting(state, key, enabled);
  elseif strcmp(key, 'style')
    styles = {'wireframe', 'hiddensurface', 'contourlevels', ...
      'wireandcontour', 'implicitplot'};
    display = {'Wire Frame', 'Hidden Surface', 'Contour Levels', ...
      'Wire and Contour', 'Implicit Plot'};
    index = find(strcmp(styles, requested), 1);
    if isempty(index)
      error('calculator:Ti:setGraphUnsupported3dGraphStyle', 'Unsupported 3D graph style.');
    end
    previous = state.graphEnvironment.surfaceStyle;
    state.graphEnvironment.surfaceStyle = display{index};
  else
    error('calculator:Ti:setGraphUnsupportedGraphModeName', 'Unsupported graph mode name.');
  end
end

function [value, previous] = ti92NamedGraphSetting(requested, names, current)
  index = find(strcmp(names, requested), 1);
  if isempty(index)
    error('calculator:Ti:setGraphUnsupportedGraphSetting', 'Unsupported graph setting.');
  end
  previous = current;
  value = [upper(names{index}(1)), names{index}(2:end)];
end

function [enabled, previous] = ti92OnOffGraphSetting(state, key, requested)
  if ~any(strcmp(requested, {'on', 'off'}))
    error('calculator:Ti:setGraphGraphSettingOff', 'This graph setting must be On or Off.');
  end
  if strcmp(key, 'grid')
    current = state.controls.graphGrid.Value;
  elseif strcmp(key, 'axes')
    current = state.controls.graphAxesVisible.Value;
  elseif strcmp(key, 'labels')
    current = state.graphEnvironment.labels;
  else
    current = state.graphEnvironment.leadingCursor;
  end
  previous = 'Off';
  if current
    previous = 'On';
  end
  enabled = strcmp(requested, 'on');
end

function state = ti92StoreOnOffGraphSetting(state, key, enabled)
  if strcmp(key, 'grid')
    state.controls.graphGrid.Value = enabled;
  elseif strcmp(key, 'axes')
    state.controls.graphAxesVisible.Value = enabled;
  elseif strcmp(key, 'labels')
    state.graphEnvironment.labels = enabled;
  else
    state.graphEnvironment.leadingCursor = enabled;
  end
end
%=============================================================================
