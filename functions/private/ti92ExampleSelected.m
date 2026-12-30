%=============================================================================
function ti92ExampleSelected(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls.input.Value = source.Value;
  fig . UserData = state;
end
%=============================================================================
