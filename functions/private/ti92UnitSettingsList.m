%=============================================================================
function list = ti92UnitSettingsList(state)
  list = {state.unitSystem};
  for k = 1:size(state.unitDefaults, 1)
    unit = state.unitDefaults{k, 2};
    if ~strcmpi(unit, 'NONE')
      unit = ['_', unit];
    end
    list(end + 1:end + 2) = {state.unitDefaults{k, 1}, unit};
  end
end
%=============================================================================
