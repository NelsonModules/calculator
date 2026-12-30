%=============================================================================
function ti92LoadTextCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = strtrim(char(state.controls.textName.Value));
  try
    document = evalin('base', name);
    if ~(iscell(document) || ischar(document) || isstring(document))
      error('calculator:Ti:textType', 'Document variable must contain text.');
    end
    state.controls.textDocument.Value = document;
    state.controls.textStatus.Text = ['Loaded ', name];
    state.controls.status.Text = ti92StatusText(state, 'TEXT');
  catch e
    state.controls.textStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
