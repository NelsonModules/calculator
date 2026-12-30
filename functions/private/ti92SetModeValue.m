%=============================================================================
function [state, splitChanged] = ti92SetModeValue(state, key, setting)
  splitChanged = false;
  requested = lower(strtrim(char(setting)));
  compact = ti92ModeKey(requested);
  if strcmp(key, 'graph')
    state = ti92StoreGraphMode(state, requested, false);
  elseif any(strcmp(key, {'graph2', 'graphtwo'}))
    state = ti92StoreGraphMode(state, requested, true);
  elseif strcmp(key, 'displaydigits')
    state = ti92StoreDisplayDigits(state, requested);
  elseif strcmp(key, 'angle')
    state = ti92StoreAngleMode(state, compact);
  elseif strcmp(key, 'exponentialformat')
    state = ti92StoreNamedMode(state, compact, 'numberFormat', ...
    {'normal', 'scientific', 'engineering'}, ...
    {'Normal', 'Scientific', 'Engineering'});
  elseif strcmp(key, 'complexformat')
    state = ti92StoreNamedMode(state, compact, 'complexFormat', ...
    {'real', 'rectangular', 'polar'}, {'Real', 'Rectangular', 'Polar'});
  elseif strcmp(key, 'vectorformat')
    state = ti92StoreNamedMode(state, compact, 'vectorFormat', ...
    {'rectangular', 'cylindrical', 'spherical'}, ...
    {'Rectangular', 'Cylindrical', 'Spherical'});
  elseif strcmp(key, 'prettyprint')
    state.prettyPrint = ti92ModeBoolean(compact, 'Pretty Print');
  elseif strcmp(key, 'splitscreen')
    state.splitMode = ti92SplitModeName(compact);
    state.controls.modeSplitMode.Value = state.splitMode;
    splitChanged = true;
  elseif any(strcmp(key, {'split1app', 'split2app'}))
    state = ti92StoreSplitApplication(state, key, requested);
    splitChanged = true;
  elseif strcmp(key, 'numberofgraphs')
    state.numberOfGraphs = ti92GraphCount(compact);
  elseif strcmp(key, 'splitscreenratio')
    state.splitRatio = ti92SplitRatioName(compact);
    state.controls.modeSplitRatio.Value = state.splitRatio;
    splitChanged = true;
  elseif strcmp(key, 'exactapprox')
    state = ti92StoreResultMode(state, compact);
  elseif strcmp(key, 'base')
    state.baseMode = ti92BaseModeName(compact);
    state.controls.modeBaseMode.Value = state.baseMode;
  else
    error('calculator:Ti:setModeUnsupportedModeName', 'Unsupported mode name.');
  end
end

function state = ti92StoreGraphMode(state, requested, secondGraph)
  compact = ti92ModeKey(requested);
  keys = {'function', 'parametric', 'polar', 'sequence', '3d', ...
    'diffequations', 'differentialequations'};
  values = {'Function', 'Parametric', 'Polar', 'Sequence', '3D', ...
    'Differential Eq.', 'Differential Eq.'};
  index = find(strcmp(keys, compact), 1);
  if isempty(index)
    error('calculator:Ti:setModeUnsupportedGraphModeSetting', 'Unsupported graph mode setting.');
  end
  if secondGraph
    state.graphMode2 = values{index};
    return
  end
  state.graphMode = values{index};
  state.controls.modeGraphMode.Value = state.graphMode;
  advanced = ti92GraphModeAdvancedName(state.graphMode);
  if ~isempty(advanced)
    state = ti92ApplyAdvancedGraphMode(state, advanced, false);
  end
end

function state = ti92StoreDisplayDigits(state, requested)
  token = regexp(requested, '^(fix|float)\s*([0-9]*)$', 'tokens', 'once');
  if isempty(token)
    error('calculator:Ti:setModeDisplayDigitsFixFloat', 'Display Digits must be Fix or Float with 0-12 digits.');
  end
  digits = state.displayDigits;
  if ~isempty(token{2})
    digits = str2double(token{2});
  end
  if digits < 0 || digits > 12 || digits ~= round(digits)
    error('calculator:Ti:setModeDisplayDigitsBetween0', 'Display Digits must be between 0 and 12.');
  end
  state.displayFormat = [upper(token{1}(1)), token{1}(2:end)];
  state.displayDigits = digits;
  state.controls.modeDisplayDigits.Value = digits;
  state.controls.toolsDisplayDigits.Value = digits;
end

function state = ti92StoreAngleMode(state, compact)
  names = {'radian', 'rad', 'degree', 'deg', 'gradian', 'grad'};
  values = {'RAD', 'RAD', 'DEG', 'DEG', 'GRAD', 'GRAD'};
  index = find(strcmp(names, compact), 1);
  if isempty(index)
    error('calculator:Ti:setModeUnsupportedAngleSetting', 'Unsupported angle setting.');
  end
  state.angleMode = values{index};
  state.controls.modeAngleMode.Value = state.angleMode;
  state.controls.toolsAngleMode.Value = state.angleMode;
end
%=============================================================================
