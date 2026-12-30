%=============================================================================
function ti92SolverToHomeCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSolverControls(state);
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ~ok || ~(isnumeric(result) || ischar(result) || isstring(result))
    if ok
      ti92SetSolverOutput(state.controls.solverOutput, ...
      'This result cannot be inserted.');
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  state.solverResult = result;
  if isnumeric(result)
    inserted = mat2str(result, 15);
  else
    inserted = char(result);
  end
  state.controls.input.Value = [state.controls.input.Value, inserted];
  state = ti92HideApplications(state);
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig.UserData = state;
end
%=============================================================================
