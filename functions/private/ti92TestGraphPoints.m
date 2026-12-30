%=============================================================================
function [value, text] = ti92TestGraphPoints(state, command, arguments)
  [points, resultSize] = ti92GraphCommandPoints(state, command, arguments);
  value = ti92GraphPixelState(state.graphDrawObjects, points);
  value = reshape(value, resultSize);
  if isscalar(value)
    if value
      text = 'true';
    else
      text = 'false';
    end
  else
    text = mat2str(value);
  end
end
%=============================================================================
