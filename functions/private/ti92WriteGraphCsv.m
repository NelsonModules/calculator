%=============================================================================
function ti92WriteGraphCsv(filename, state)
  if ~isfield(state, 'graphTraceX') || isempty(state.graphTraceX)
    error('calculator:Ti:noGraphData', 'Plot a function before exporting samples.');
  end
  labels = state.graphTraceLabels;
  x = state.graphTraceX{1}(:);
  values = zeros(numel(x), numel(state.graphTraceY) + 1);
  values(:, 1) = x;
  for k = 1:numel(state.graphTraceY)
    values(:, k + 1) = state.graphTraceY{k}(:);
  end
  ti92WriteLabeledMatrixCsv(filename, [{'x'}, labels], values);
end
%=============================================================================
