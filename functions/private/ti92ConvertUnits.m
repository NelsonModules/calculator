%=============================================================================
function [ok, text, result] = ti92ConvertUnits(value, fromUnit, toUnit)
  result = [];
  try
    [fromCategory, baseValue] = ti92ToBase(value, char(fromUnit));
    [toCategory, convertedValue] = ti92FromBase(baseValue, char(toUnit));
    if ~strcmp(fromCategory, toCategory)
      error('calculator:Ti:unitMismatch', 'Units must belong to the same category.');
    end
    result = convertedValue;
    text = [num2str(value, 15), ' ', char(fromUnit), ' = ', ...
    num2str(result, 15), ' ', char(toUnit)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end

function [category, base] = ti92ToBase(value, unit)
  [category, scale, offset] = ti92UnitDefinition(unit);
  base = value * scale + offset;
end

function [category, value] = ti92FromBase(base, unit)
  [category, scale, offset] = ti92UnitDefinition(unit);
  value = (base - offset) / scale;
end

function [category, scale, offset] = ti92UnitDefinition(unit)
  [units, categories, scales, offsets] = ti92UnitCatalog();
  index = find(strcmp(unit, units), 1);
  if isempty(index)
    error('calculator:Ti:unknownUnit', 'Unknown unit: %s', unit);
  end
  category = categories{index};
  scale = scales(index);
  offset = offsets(index);
end
%=============================================================================
