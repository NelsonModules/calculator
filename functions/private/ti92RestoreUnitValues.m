%=============================================================================
function controls = ti92RestoreUnitValues(controls, values)
  controls.unitValue.Value = values.value;
  if isfield(values, 'category')
    controls.unitCategory.Value = values.category;
  else
    controls.unitCategory.Value = ti92UnitCategoryFor(values.from);
  end
  controls = ti92ConfigureUnitCategory(controls);
  controls.unitFrom.Value = values.from;
  controls.unitTo.Value = values.to;
end
%=============================================================================
