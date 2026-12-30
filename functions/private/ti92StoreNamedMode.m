%=============================================================================
function state = ti92StoreNamedMode(state, requested, field, names, values)
  index = find(strcmp(names, requested), 1);
  if isempty(index)
    error('calculator:Ti:setModeUnsupportedModeSetting', 'Unsupported mode setting.');
  end
  state.(field) = values{index};
  if strcmp(field, 'numberFormat')
    state.controls.modeNumberFormat.Value = state.(field);
    state.controls.toolsNumberFormat.Value = state.(field);
  elseif strcmp(field, 'complexFormat')
    state.controls.modeComplexFormat.Value = state.(field);
    state.controls.toolsComplexFormat.Value = state.(field);
  else
    state.controls.modeVectorFormat.Value = state.(field);
  end
end
%=============================================================================
