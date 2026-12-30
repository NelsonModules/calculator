%=============================================================================
function ti92SaveTextFileCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  defaultName = [char(state.controls.textName.Value), '.txt'];
  [file, path] = uiputfile({'*.txt', 'Text files'; '*.m', 'Nelson files'; '*.*', 'All files'}, ...
  'Save calculator document', defaultName);
  if isequal(file, 0)
    return
  end
  try
    filename = fullfile(path, file);
    text = ti92TextAreaText(state.controls.textDocument.Value);
    ti92WriteTextFile(filename, text);
    state.textFilePath = filename;
    state.controls.textStatus.Text = ['Saved ', file];
    state.controls.status.Text = ti92StatusText(state, 'TEXT');
  catch e
    state.controls.textStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
