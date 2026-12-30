%=============================================================================
function state = ti92ApplyWindowScale(state, scale)
  logicalScale = max(0.01, min(1, scale));
  rootScale = logicalScale;
  if isfield(state.layout, 'RenderScaleFactor')
    rootScale = rootScale * state.layout.RenderScaleFactor;
  end
  if isfield(state.layout, 'WindowScale') && ...
      abs(state.layout.WindowScale - logicalScale) < 1e-6
    return
  end
  layout = state.layout.WindowLayout;
  ti92ApplyCapturedLayout(layout, logicalScale, logicalScale);
  state.controls.root.Position = [0 0 state.layout.DesignSize * rootScale];
  state.layout.WindowScale = logicalScale;
  state.layout.LogicalWindowScale = logicalScale;
  state = ti92SetLcdMode(state, state.lcdMode);
  if state.appOpen && ~state.splitOpen
    state.controls.tabs.Position = ti92ScaledPosition(state, [630 82 370 526]);
    state = ti92ApplyPageScale(state, state.controls.tabs.SelectedTab);
  end
end
%=============================================================================
