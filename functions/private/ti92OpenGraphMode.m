%=============================================================================
function state = ti92OpenGraphMode(state)
  mode = state.graphMode;
  if strcmp(mode, 'Function')
    state = ti92ShowApplication(state, state.controls.graphTab, 'GRAPH');
  elseif strcmp(mode, 'Sequence')
    state = ti92ShowApplication(state, state.controls.sequenceTab, 'SEQ');
  elseif strcmp(mode, '3D')
    state = ti92ShowApplication(state, state.controls.surfaceTab, '3D');
  else
    advancedMode = ti92GraphModeAdvancedName(mode);
    state = ti92ApplyAdvancedGraphMode(state, advancedMode, false);
    state = ti92ShowApplication(state, state.controls.advancedGraphTab, 'GRAPH');
  end
end
%=============================================================================
