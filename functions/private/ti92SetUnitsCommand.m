%=============================================================================
function [state, previous] = ti92SetUnitsCommand(state, expression)
  previous = ti92UnitSettingsList(state);
  try
    values = evalin('base', char(expression));
  catch
    error('calculator:Ti:setUnitsUnableEvaluateUnitSettings', 'Unable to evaluate the unit settings list.');
  end
  if ~iscell(values) || isempty(values)
    error('calculator:Ti:setUnitsUnitSettingsNonemptyCell', 'Unit settings must be a nonempty cell array.');
  end
  values = values(:).';
  for k = 1:numel(values)
    if ~(ischar(values{k}) || (isstring(values{k}) && isscalar(values{k})))
      error('calculator:Ti:setUnitsUnitSettingsContainText', 'Unit settings must contain text values.');
    end
    values{k} = char(values{k});
  end
  system = upper(strtrim(values{1}));
  if ~any(strcmp(system, {'SI', 'ENG/US', 'CUSTOM'}))
    error('calculator:Ti:setUnitsUnitSystemSiEng', 'Unit system must be SI, ENG/US, or CUSTOM.');
  end
  if any(strcmp(system, {'SI', 'ENG/US'}))
    if numel(values) ~= 1
      error('calculator:Ti:setUnitsBuiltUnitSystemsDo', 'Built-in unit systems do not accept category pairs.');
    end
    state.unitDefaults = ti92DefaultUnitSettings(system);
  else
    state = ti92ApplyCustomUnitPairs(state, values(2:end));
  end
  state.unitSystem = system;
  state.controls.unitTitle.Text = ['Unit conversion [', system, ']'];
  state = ti92ApplySelectedDefaultUnit(state);
end

function state = ti92ApplyCustomUnitPairs(state, pairs)
  if rem(numel(pairs), 2) ~= 0
    error('calculator:Ti:setUnitsCustomSettingsRequireCategory', 'CUSTOM settings require category and unit pairs.');
  end
  if isempty(state.unitDefaults)
    state.unitDefaults = ti92DefaultUnitSettings('SI');
  end
  [units, categories] = ti92UnitCatalog();
  for k = 1:2:numel(pairs)
    categoryIndex = find(strcmpi(state.unitDefaults(:, 1), strtrim(pairs{k})), 1);
    if isempty(categoryIndex)
      error('calculator:Ti:setUnitsUnknownUnitCategoryS', 'Unknown unit category: %s.', pairs{k});
    end
    category = state.unitDefaults{categoryIndex, 1};
    unit = strtrim(pairs{k + 1});
    if startsWith(unit, '_')
      unit = unit(2:end);
    end
    valid = units(strcmp(categories, category));
    unitIndex = find(strcmpi(valid, unit), 1);
    if isempty(unitIndex)
      error('calculator:Ti:setUnitsUnitSNotValid', 'Unit %s is not valid for %s.', unit, category);
    end
    state.unitDefaults{categoryIndex, 2} = valid{unitIndex};
  end
end

function state = ti92ApplySelectedDefaultUnit(state)
  category = char(state.controls.unitCategory.Value);
  index = find(strcmp(state.unitDefaults(:, 1), category), 1);
  if isempty(index)
    return
  end
  state.controls = ti92ConfigureUnitCategory(state.controls);
  unit = state.unitDefaults{index, 2};
  if any(strcmp(state.controls.unitFrom.Items, unit))
    state.controls.unitFrom.Value = unit;
  end
end
%=============================================================================
