%=============================================================================
function state = ti92StoreResultMode(state, requested)
  names = {'auto', 'exact', 'approx', 'approximate'};
  values = {'AUTO', 'EXACT', 'APPROX', 'APPROX'};
  index = find(strcmp(names, requested), 1);
  if isempty(index)
    error('calculator:Ti:setModeUnsupportedExactApproxSetting', 'Unsupported Exact/Approx setting.');
  end
  state.resultMode = values{index};
  state.controls.modeResultMode.Value = state.resultMode;
  state.controls.toolsResultMode.Value = state.resultMode;
end
%=============================================================================
