%=============================================================================
function controls = ti92ConfigureUnitCategory(controls)
  [units, categories] = ti92UnitCatalog();
  items = units(strcmp(categories, char(controls.unitCategory.Value)));
  previousFrom = char(controls.unitFrom.Value);
  previousTo = char(controls.unitTo.Value);
  controls.unitFrom.Items = items;
  controls.unitTo.Items = items;
  if any(strcmp(previousFrom, items))
    controls.unitFrom.Value = previousFrom;
  else
    controls.unitFrom.Value = items{1};
  end
  if any(strcmp(previousTo, items))
    controls.unitTo.Value = previousTo;
  else
    controls.unitTo.Value = items{min(2, numel(items))};
  end
end
%=============================================================================
