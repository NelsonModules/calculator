%=============================================================================
function ti92SequenceToHomeCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSequenceControls(state);
  state.controls.sequenceOutput.Value = ti92SplitLines(text);
  if ~ok || ~isnumeric(result)
    if ok
      state.controls.sequenceOutput.Value = {'Only numeric results can be inserted.'};
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  state.sequenceResult = result;
  state.controls.input.Value = [state.controls.input.Value, mat2str(result, 15)];
  state = ti92HideApplications(state);
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig.UserData = state;
end
%=============================================================================
