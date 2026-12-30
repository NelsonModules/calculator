%=============================================================================
function position = ti92ScaledPosition(state, position)
  scale = 1;
  if isfield(state, 'layout') && isfield(state.layout, 'WindowScale')
    scale = state.layout.WindowScale;
  end
  position = position .* scale;
  position(3:4) = max(1, position(3:4));
end
%=============================================================================
