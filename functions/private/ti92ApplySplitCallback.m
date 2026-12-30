%=============================================================================
function ti92ApplySplitCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.splitMode = char(state.controls.modeSplitMode.Value);
  state.splitRatio = char(state.controls.modeSplitRatio.Value);
  state.splitApp1 = char(state.controls.modeSplitApp1.Value);
  state.splitApp2 = char(state.controls.modeSplitApp2.Value);
  if ~strcmp(state.splitMode, 'FULL') && strcmp(state.splitApp1, state.splitApp2)
    state.splitMode = 'FULL';
    state.controls.modeSplitMode.Value = 'FULL';
  end
  if strcmp(state.splitMode, 'FULL')
    state = ti92ExitSplitScreen(state, false);
  else
    state = ti92EnterSplitScreen(state);
  end
  state.controls = ti92ConfigureSplitControls(state.controls);
  fig.UserData = state;
end
%=============================================================================
