%=============================================================================
function [size, state] = ti92LogicalWindowSize(state, fig)
  size = fig.Position(3:4);
  if strcmp(fig.Visible, 'off') || ...
      ~isfield(state.layout, 'RenderScaleFactor')
    state.layout.LastLogicalWindowSize = size;
    return
  end
  factor = state.layout.RenderScaleFactor;
  reportsScaled = false;
  if isfield(state.layout, 'WindowReportsScaled')
    reportsScaled = state.layout.WindowReportsScaled;
  end
  if factor > 1 && isfield(state.layout, 'LastLogicalWindowSize')
    previous = state.layout.LastLogicalWindowSize;
    tolerance = max([0.5 0.5], previous * 0.01);
    if ~reportsScaled
      reportsScaled = all(abs(size * factor - previous) <= tolerance) && ...
        any(abs(size - previous) > tolerance);
    elseif all(abs(size - previous) <= tolerance) && ...
        any(abs(size * factor - previous) > tolerance)
      reportsScaled = false;
    end
  end
  if reportsScaled
    size = size * factor;
  end
  state.layout.WindowReportsScaled = reportsScaled;
  state.layout.LastLogicalWindowSize = size;
end
%=============================================================================
