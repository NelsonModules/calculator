%=============================================================================
function ti92OpenProgramFileCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [file, path] = uigetfile({'*.tib;*.m', 'Calculator programs'; '*.*', 'All files'}, ...
  'Open calculator program');
  if isequal(file, 0)
    return
  end
  try
    filename = fullfile(path, file);
    state.controls.programInput.Value = ti92SplitLines(ti92ReadTextFile(filename));
    [~, ~, extension] = fileparts(filename);
    if strcmpi(extension, '.m')
      state.controls.programLanguage.Value = 'Nelson';
    else
      state.controls.programLanguage.Value = 'TI-BASIC';
    end
    state.programFilePath = filename;
    state.controls.programOutput.Value = {['Opened ', file]};
    state.controls.status.Text = ti92StatusText(state, 'PRG');
  catch e
    state.controls.programOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
