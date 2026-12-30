%=============================================================================
function state = ti92SyncGraphQuickFromTable(state)
  data = state.controls.graphFunctionTable.Data;
  expressions = {};
  for row = 1:size(data, 1)
    enabled = data{row, 1};
    if (islogical(enabled) || isnumeric(enabled)) && enabled && ...
        ~isempty(strtrim(char(data{row, 3})))
      expressions{end + 1} = char(data{row, 3});
    end
  end
  state.controls.graphExpression.Value = strjoin(expressions, '; ');
  state.graphQuickSnapshot = char(state.controls.graphExpression.Value);
end
%=============================================================================
