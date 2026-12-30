%=============================================================================
function ti92SolverOperationChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureSolverOperation(state.controls);
  operation = char(source.Value);
  if any(strcmp(operation, {'All roots in range', 'Bracket scan'}))
    state.controls.solverParameter.Value = '401';
  elseif strcmp(state.controls.solverParameter.Enable, 'on')
    state.controls.solverParameter.Value = '20';
  end
  if strcmp(operation, 'Secant iterations') && ...
      isempty(strfind(char(state.controls.solverGuess.Value), '['))
    state.controls.solverGuess.Value = '[0 1]';
  end
  fig.UserData = state;
end
%=============================================================================
