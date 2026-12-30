%=============================================================================
function ti92PolynomialOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state.controls = ti92ConfigurePolynomialOperation(state.controls);
  fig . UserData = state;
end
%=============================================================================
