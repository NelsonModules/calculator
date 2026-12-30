%=============================================================================
function state = ti92GraphTraceStep(state, direction)
  if ~isfield(state, 'graphTraceX') || isempty(state.graphTraceX)
    error('calculator:Ti:noGraphTracePlotFunctionBeforeUsing', 'Plot a function before using TRACE.');
  end
  functionIndex = state.graphTraceFunction;
  x = state.graphTraceX{functionIndex};
  y = state.graphTraceY{functionIndex};
  delta = 1;
  if strcmp(direction, 'current')
    delta = 0;
  elseif strcmp(direction, 'previous')
    delta = -1;
  end
  state.graphTraceIndex = min(numel(x), max(1, state.graphTraceIndex + delta));
  state = ti92DrawTraceMarker(state, x, y);
end
%=============================================================================
