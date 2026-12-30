%=============================================================================
function state = ti92ResizeForSplit(state)
  fig = ancestor(state.controls.input, 'figure');
  normal = state.layout.NormalPosition;
  if strcmp(state.splitMode, 'LEFT-RIGHT')
    designSize = [1420 700];
  else
    designSize = [1050 1040];
  end
  target = [normal(1:2), designSize];
  target = ti92FitPositionToScreen(target, designSize);
  fig.Position = target;
  state = ti92ApplyWindowScale(state, min(target(3:4) ./ designSize));
end
%=============================================================================
