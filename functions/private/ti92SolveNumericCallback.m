%=============================================================================
function ti92SolveNumericCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  expression = char(state.controls.solverExpression.Value);
  variables = char(state.controls.solverVariables.Value);
  guesses = char(state.controls.solverGuess.Value);
  if contains(expression, ';') || contains(variables, ',')
    [ok, text, result] = ti92SolveSystem(expression, variables, guesses);
  else
    try
      guess = eval(guesses);
      [ok, text, result] = ti92SolveNumeric(expression, guess);
    catch e
      ok = false;
      text = e.message;
      result = [];
    end
  end
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ok
    state.solverResult = result;
    state.controls.status.Text = ti92StatusText(state, 'SOLVE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
