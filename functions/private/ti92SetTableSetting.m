%=============================================================================
function [state, previous] = ti92SetTableSetting(state, mode, setting)
  key = lower(regexprep(char(mode), '[^A-Za-z]', ''));
  requested = lower(regexprep(char(setting), '\s+', ''));
  if strcmp(key, 'graphtable')
    [enabled, previous] = ti92TableOnOff(requested, state.tableGraphLink);
    state.tableGraphLink = enabled;
    state.controls.tableGraphLink.Value = enabled;
    state = ti92ClearTableValues(state, 'Graph-table link changed.');
  elseif strcmp(key, 'independent')
    if ~any(strcmp(requested, {'auto', 'ask'}))
      error('calculator:Ti:setTableIndependentAutoAsk', 'Independent must be Auto or Ask.');
    end
    previous = 'Auto';
    if strcmp(state.controls.tableMode.Value, 'Manual')
      previous = 'Ask';
    end
    modeValue = 'Automatic';
    if strcmp(requested, 'ask')
      if any(strcmp(state.graphMode, {'Differential Eq.', '3D'}))
        error('calculator:Ti:setTableIndependentAskUnavailableGraph', 'Independent Ask is unavailable in this graph mode.');
      end
      modeValue = 'Manual';
    end
    state.controls.tableMode.Value = modeValue;
    state.controls = ti92ConfigureTableMode(state.controls, modeValue);
    state = ti92ClearTableValues(state, [modeValue, ' table']);
  else
    error('calculator:Ti:setTableUnsupportedTableModeName', 'Unsupported table mode name.');
  end
end

function [enabled, previous] = ti92TableOnOff(requested, current)
  if ~any(strcmp(requested, {'on', 'off'}))
    error('calculator:Ti:setTableGraphTableOff', 'Graph <-> Table must be On or Off.');
  end
  previous = 'Off';
  if current
    previous = 'On';
  end
  enabled = strcmp(requested, 'on');
end
%=============================================================================
