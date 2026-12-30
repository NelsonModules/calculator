%=============================================================================
function value = ti92ModeValue(state, key)
  if strcmp(key, 'graph')
    value = upper(ti92ModeGraphName(state.graphMode));
  elseif strcmp(key, 'displaydigits')
    value = upper([state.displayFormat, ' ', num2str(state.displayDigits)]);
  elseif strcmp(key, 'angle')
    value = ti92ModeAngleName(state.angleMode);
  elseif strcmp(key, 'exponentialformat')
    value = upper(state.numberFormat);
  elseif strcmp(key, 'complexformat')
    value = upper(state.complexFormat);
  elseif strcmp(key, 'vectorformat')
    value = upper(state.vectorFormat);
  elseif strcmp(key, 'prettyprint')
    value = ti92ModeOnOff(state.prettyPrint);
  elseif strcmp(key, 'splitscreen')
    value = upper(state.splitMode);
  elseif strcmp(key, 'split1app')
    value = state.splitApp1;
  elseif strcmp(key, 'split2app')
    value = state.splitApp2;
  elseif strcmp(key, 'numberofgraphs')
    value = num2str(state.numberOfGraphs);
  elseif any(strcmp(key, {'graph2', 'graphtwo'}))
    value = upper(ti92ModeGraphName(state.graphMode2));
  elseif strcmp(key, 'splitscreenratio')
    value = state.splitRatio;
  elseif strcmp(key, 'exactapprox')
    value = ti92ModeResultName(state.resultMode);
  elseif strcmp(key, 'base')
    value = upper(state.baseMode);
  else
    error('calculator:Ti:getModeUnsupportedModeName', 'Unsupported mode name.');
  end
end

function name = ti92ModeGraphName(value)
  name = value;
  if strcmp(value, 'Differential Eq.')
    name = 'Diff Equations';
  end
end

function name = ti92ModeAngleName(value)
  names = {'RAD', 'DEG', 'GRAD'};
  display = {'RADIAN', 'DEGREE', 'GRADIAN'};
  index = find(strcmp(names, value), 1);
  if isempty(index)
    error('calculator:Ti:getModeUnsupportedAngleModeValue', 'Unsupported angle mode value.');
  end
  name = display{index};
end

function value = ti92ModeOnOff(enabled)
  value = 'OFF';
  if enabled
    value = 'ON';
  end
end

function name = ti92ModeResultName(value)
  name = value;
  if strcmp(value, 'APPROX')
    name = 'APPROXIMATE';
  end
end
%=============================================================================
