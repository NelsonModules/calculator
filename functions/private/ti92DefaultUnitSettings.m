%=============================================================================
function defaults = ti92DefaultUnitSettings(system)
  [units, categories] = ti92UnitCatalog();
  names = {};
  defaults = cell(0, 2);
  for k = 1:numel(categories)
    category = categories{k};
    if any(strcmp(names, category))
      continue
    end
    names{end + 1} = category;
    defaults(end + 1, :) = {category, units{k}};
  end
  if strcmpi(system, 'ENG/US')
    replacements = {'Length', 'ft'; 'Area', 'ft2'; 'Volume', 'galUS'; ...
      'Mass', 'lb'; 'Speed', 'mph'; 'Acceleration', 'ft/s2'; ...
      'Force', 'lbf'; 'Pressure', 'psi'; 'Energy', 'BTU'; ...
      'Power', 'hp'; 'Temperature', 'F'};
    for k = 1:size(replacements, 1)
      index = find(strcmp(defaults(:, 1), replacements{k, 1}), 1);
      if ~isempty(index)
        defaults{index, 2} = replacements{k, 2};
      end
    end
  end
end
%=============================================================================
