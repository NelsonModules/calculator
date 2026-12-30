%=============================================================================
function ti92TranslateProgramCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  code = ti92TextAreaText(state.controls.programInput.Value);
  try
    if strcmp(char(state.controls.programLanguage.Value), 'TI-BASIC')
      code = ti92TranslateTiBasic(code);
    end
    state.controls.programOutput.Value = ti92SplitLines(code);
    state.controls.status.Text = ti92StatusText(state, 'PRG');
  catch e
    state.controls.programOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
