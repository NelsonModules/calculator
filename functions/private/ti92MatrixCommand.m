%=============================================================================
function ti92MatrixCommand(source, command)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateMatrixControls(state, command);
  state.controls.matrixOutput.Value = ti92SplitLines(text);
  if ok
    state.matrixResult = result;
    state.controls.status.Text = ti92StatusText(state, 'MAT');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
