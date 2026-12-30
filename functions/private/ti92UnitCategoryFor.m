%=============================================================================
function category = ti92UnitCategoryFor(unit)
  [units, categories] = ti92UnitCatalog();
  index = find(strcmp(char(unit), units), 1);
  if isempty(index)
    error('calculator:Ti:unknownUnit', 'Unknown unit: %s', char(unit));
  end
  category = categories{index};
end
%=============================================================================
