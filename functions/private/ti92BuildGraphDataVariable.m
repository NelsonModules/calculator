%=============================================================================
function state = ti92BuildGraphDataVariable(state, arguments)
  ti92RequireVariableArgumentCount(arguments, 0, 1, 'BldData');
  name = 'sysData';
  if ~isempty(arguments)
    name = strtrim(char(arguments{1}));
  end
  if ~isvarname(name)
    error('calculator:Ti:dataNameBlddataRequiresValidVariable', 'BldData requires a valid variable name.');
  elseif ~isfield(state, 'graphSampleData') || isempty(state.graphSampleData)
    error('calculator:Ti:graphData', 'Plot a graph before using BldData.');
  end
  [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, name);
  if ~allowed
    error('calculator:Ti:variableProtected', message);
  end
  data = state.graphSampleData;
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
  state.controls.dataStatus.Text = ['Built ', name, ' from graph'];
  state = ti92RefreshVariableControls(state, name, ['Built graph data ', name, '.']);
end
%=============================================================================
