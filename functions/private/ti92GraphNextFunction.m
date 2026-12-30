%=============================================================================
function state = ti92GraphNextFunction(state)
  if ~isfield(state, 'graphTraceX') || isempty(state.graphTraceX)
    error('calculator:Ti:noGraphTracePlotFunctionBeforeChanging', 'Plot a function before changing TRACE function.');
  end
  state.graphTraceFunction = rem(state.graphTraceFunction, numel(state.graphTraceX)) + 1;
  count = numel(state.graphTraceX{state.graphTraceFunction});
  state.graphTraceIndex = min(count, max(1, state.graphTraceIndex));
  state = ti92DrawTraceMarker(state, ...
  state.graphTraceX{state.graphTraceFunction}, state.graphTraceY{state.graphTraceFunction});
end
%=============================================================================
