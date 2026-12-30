%=============================================================================
function state = ti92SetGraphFunctionsEnabled(state, command, arguments)
  data = state.controls.graphFunctionTable.Data;
  if isempty(arguments)
    rows = 1:size(data, 1);
  else
    rows = zeros(1, numel(arguments));
    for k = 1:numel(arguments)
      value = ti92GraphDrawingArgumentValue(arguments{k});
      if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
          value ~= round(value) || value < 1 || value > 99
        error('calculator:Ti:graphFunctionRowFunctionNumbersIntegersFrom', 'Function numbers must be integers from 1 through 99.');
      end
      rows(k) = value;
    end
  end
  if strcmp(command, 'fnoff')
    data = ti92EnsureGraphRows(data, max(rows));
    for row = rows
      data{row, 1} = false;
    end
  else
    data = ti92EnsureGraphRows(data, max(rows));
    for row = rows
      if isempty(strtrim(char(data{row, 3})))
        if ~isempty(arguments)
          error('calculator:Ti:graphFunctionUndefined', 'Function y%s is not defined.', num2str(row));
        end
      else
        data{row, 1} = true;
      end
    end
  end
  state.controls.graphFunctionTable.Data = data;
  state = ti92SyncGraphQuickFromTable(state);
end

function data = ti92EnsureGraphRows(data, last)
  styles = {'Line', 'Dashed', 'Points', 'Both', 'Dotted', 'Thick'};
  for row = size(data, 1) + 1:last
    style = styles{rem(row - 1, numel(styles)) + 1};
    data(row, :) = {false, ['y', num2str(row)], '', style};
  end
end
%=============================================================================
