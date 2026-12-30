%=============================================================================
function ti92RunProgramCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  code = ti92TextAreaText(state.controls.programInput.Value);
  language = char(state.controls.programLanguage.Value);
  assignin('base', 'ti92__programFigure', fig);
  [ok, output] = ti92ExecuteProgram(code, language, state.controls.programInputs.Value);
  fig = evalin('base', 'ti92__programFigure');
  evalin('base', 'clear(''ti92__programFigure'')');
  state = fig.UserData;
  state.controls.programOutput.Value = ti92SplitLines(output);
  fig . UserData = state;
  ti92ApplyPendingGraphCommand(state.controls.programInput, []);
  state = fig.UserData;
  if ok
    state.controls.status.Text = ti92StatusText(state, 'PRG');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
