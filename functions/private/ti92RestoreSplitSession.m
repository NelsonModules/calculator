%=============================================================================
function state = ti92RestoreSplitSession(state, session)
  if isfield(session, 'splitScreen')
    split = session.splitScreen;
    modes = {'FULL', 'LEFT-RIGHT', 'TOP-BOTTOM'};
    ratios = {'1:1', '1:2', '2:1'};
    names = ti92ApplicationNames();
    if any(strcmp(split.mode, modes))
      state.splitMode = split.mode;
    end
    if any(strcmp(split.ratio, ratios))
      state.splitRatio = split.ratio;
    end
    if any(strcmp(split.app1, names))
      state.splitApp1 = split.app1;
    end
    if any(strcmp(split.app2, names))
      state.splitApp2 = split.app2;
    end
    if isfield(split, 'activePane') && any(split.activePane == [1 2])
      state.splitActivePane = split.activePane;
    end
  else
    state.splitMode = 'FULL';
  end
  state.controls.modeSplitMode.Value = state.splitMode;
  state.controls.modeSplitRatio.Value = state.splitRatio;
  state.controls.modeSplitApp1.Value = state.splitApp1;
  state.controls.modeSplitApp2.Value = state.splitApp2;
  state.controls = ti92ConfigureSplitControls(state.controls);
  if strcmp(state.splitMode, 'FULL')
    state = ti92ExitSplitScreen(state, false);
  else
    state = ti92EnterSplitScreen(state);
  end
end
%=============================================================================
