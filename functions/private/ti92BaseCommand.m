%=============================================================================
function ti92BaseCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  bits = str2double(state.controls.baseBits.Value);
  [ok, text] = ti92BaseCalculate(state.controls.baseA.Value, ...
  state.controls.baseB.Value, command, bits);
  state.controls.baseOutput.Value = ti92SplitLines(text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'BASE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
