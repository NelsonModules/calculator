%=============================================================================
function state = ti92SetGraphFunctionStyle(state, arguments)
  ti92RequireGraphDrawingCount(arguments, 2, 'Style');
  row = ti92GraphDrawingArgumentValue(arguments{1});
  if ~isnumeric(row) || ~isscalar(row) || ~isfinite(row) || ...
      row ~= round(row) || row < 1 || row > 99
    error('calculator:Ti:graphFunctionRowFunctionNumberIntegerFrom', 'The function number must be an integer from 1 through 99.');
  end
  data = state.controls.graphFunctionTable.Data;
  if row > size(data, 1) || isempty(strtrim(char(data{row, 3})))
    error('calculator:Ti:graphFunctionUndefined', 'Function y%s is not defined.', num2str(row));
  end
  requested = lower(regexprep(ti92GraphDrawingTextArgument(arguments{2}), '\s+', ''));
  names = {'line', 'dot', 'square', 'thick', 'animate', 'path', 'above', 'below'};
  values = {'Line', 'Points', 'Square', 'Thick', 'Animate', 'Path', 'Above', 'Below'};
  index = find(strcmp(names, requested), 1);
  if isempty(index)
    error('calculator:Ti:graphStyleUnsupportedGraphStyleProperty', 'Unsupported graph style property.');
  end
  data{row, 4} = values{index};
  state.controls.graphFunctionTable.Data = data;
  if round(state.controls.graphFunctionRow.Value) == row
    state.controls.graphStyle.Value = values{index};
  end
end
%=============================================================================
