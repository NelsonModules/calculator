%=============================================================================
function [state, expressions, labels, styles] = ti92PrepareGraphSeries(state, allowEmpty)
  if nargin < 2
    allowEmpty = false;
  end
  quick = char(state.controls.graphExpression.Value);
  changed = ~isfield(state, 'graphQuickSnapshot') || ...
  ~strcmp(quick, state.graphQuickSnapshot);
  data = state.controls.graphFunctionTable.Data;
  if changed
    data = ti92GraphFunctionsFromExpression( ...
    quick, data, state.controls.graphStyle.Value);
    state.controls.graphFunctionTable.Data = data;
  end
  [expressions, labels, styles] = ti92GraphEditorData(data, allowEmpty);
  quick = strjoin(expressions, '; ');
  state.controls.graphExpression.Value = quick;
  state.graphQuickSnapshot = quick;
end
%=============================================================================
