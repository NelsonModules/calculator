%=============================================================================
function ti92SaveProgramFileCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  if strcmp(char(state.controls.programLanguage.Value), 'Nelson')
    defaultName = 'ti92_program.m';
  else
    defaultName = 'ti92_program.tib';
  end
  [file, path] = uiputfile({'*.tib', 'TI-BASIC programs'; ...
  '*.m', 'Nelson programs'; '*.*', 'All files'}, ...
  'Save calculator program', defaultName);
  if isequal(file, 0)
    return
  end
  try
    filename = fullfile(path, file);
    ti92WriteTextFile(filename, ti92TextAreaText(state.controls.programInput.Value));
    state.programFilePath = filename;
    state.controls.programOutput.Value = {['Saved ', file]};
    state.controls.status.Text = ti92StatusText(state, 'PRG');
  catch e
    state.controls.programOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
