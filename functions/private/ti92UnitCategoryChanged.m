%=============================================================================
function ti92UnitCategoryChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls = ti92ConfigureUnitCategory(state.controls);
  state.controls.unitOutput.Value = { ...
  ['Selected ', char(state.controls.unitCategory.Value), ' units.']};
  fig . UserData = state;
end
%=============================================================================
