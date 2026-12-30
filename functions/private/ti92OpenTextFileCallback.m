%=============================================================================
function ti92OpenTextFileCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [file, path] = uigetfile({'*.txt;*.m', 'Text and Nelson files'; '*.*', 'All files'}, ...
  'Open calculator document');
  if isequal(file, 0)
    return
  end
  try
    filename = fullfile(path, file);
    text = ti92ReadTextFile(filename);
    state.controls.textDocument.Value = ti92SplitLines(text);
    [~, name, extension] = fileparts(filename);
    state.controls.textName.Value = name;
    state.textFilePath = filename;
    state.controls.textStatus.Text = ['Opened ', name, extension];
    state.controls.status.Text = ti92StatusText(state, 'TEXT');
  catch e
    state.controls.textStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
