%=============================================================================
function data = ti92GraphFunctionsForSession(state)
  data = state.controls.graphFunctionTable.Data;
  quick = char(state.controls.graphExpression.Value);
  if ~isfield(state, 'graphQuickSnapshot') || ...
      ~strcmp(quick, state.graphQuickSnapshot)
    data = ti92GraphFunctionsFromExpression( ...
    quick, data, state.controls.graphStyle.Value);
  end
end
%=============================================================================
