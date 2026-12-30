%=============================================================================
function state = ti92CreateDataVariable(state, arguments)
  ti92RequireVariableArgumentCount(arguments, 2, 100, 'NewData');
  name = strtrim(char(arguments{1}));
  if ~isvarname(name)
    error('calculator:Ti:dataNameNewdataRequiresValidVariable', 'NewData requires a valid variable name.');
  end
  [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  if ~allowed
    error('calculator:Ti:variableProtected', message);
  end
  values = cell(1, numel(arguments) - 1);
  for k = 2:numel(arguments)
    values{k - 1} = ti92DataArgumentValue(arguments{k});
  end
  if numel(values) == 1 && ~isvector(values{1})
    data = values{1};
  else
    data = ti92JoinDataColumns(values);
  end
  if ~isnumeric(data) && ~islogical(data)
    error('calculator:Ti:dataTypeNewdataRequiresNumericLogical', 'NewData requires numeric or logical data.');
  end
  assignin('base', name, data);
  state.controls.dataName.Value = name;
  state.controls.dataType.Value = 'Data';
  state.controls.dataTable.Data = data;
  columns = size(data, 2);
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataTable.ColumnSortable = true(1, columns);
  state.controls.dataRows.Value = size(data, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataStatus.Text = ['Created ', name];
  state = ti92RefreshVariableControls(state, name, ['Created data ', name, '.']);
end

function data = ti92JoinDataColumns(values)
  count = numel(values{1});
  data = zeros(count, numel(values));
  for k = 1:numel(values)
    value = values{k};
    if ~(isnumeric(value) || islogical(value)) || ~isvector(value) || ...
        numel(value) ~= count
      error('calculator:Ti:dataSizeNewdataListColumnsNumeric', 'NewData list columns must be numeric vectors with equal lengths.');
    end
    data(:, k) = value(:);
  end
end
%=============================================================================
