%=============================================================================
function [value, unit] = ti92ConstantValue(name)
  [names, values, units] = ti92ConstantCatalog();
  index = find(strcmp(char(name), names), 1);
  if isempty(index)
    error('calculator:Ti:constantName', 'Unknown physical constant: %s', char(name));
  end
  value = values(index);
  unit = units{index};
end
%=============================================================================
