%=============================================================================
function state = ti92ApplyModeSplit(state)
  if ~strcmp(state.splitMode, 'FULL') && strcmp(state.splitApp1, state.splitApp2)
    error('calculator:Ti:setModeSplit1AppSplit', 'Split 1 App and Split 2 App must be different.');
  end
  if strcmp(state.splitMode, 'FULL')
    state = ti92ExitSplitScreen(state, false);
  else
    state = ti92EnterSplitScreen(state);
  end
  state.controls = ti92ConfigureSplitControls(state.controls);
end
%=============================================================================
