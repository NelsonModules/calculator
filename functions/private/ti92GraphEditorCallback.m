%=============================================================================
function ti92GraphEditorCallback(source, command)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  try
    if strcmp(command, 'quicktoeditor')
      data = ti92GraphFunctionsFromExpression( ...
      state.controls.graphExpression.Value, state.controls.graphFunctionTable.Data, ...
      state.controls.graphStyle.Value);
      state.controls.graphFunctionTable.Data = data;
      state.graphQuickSnapshot = char(state.controls.graphExpression.Value);
    elseif strcmp(command, 'editortoquick')
      [expressions, labels, styles] = ...
      ti92GraphEditorData(state.controls.graphFunctionTable.Data);
      state.controls.graphExpression.Value = strjoin(expressions, '; ');
      state.graphQuickSnapshot = char(state.controls.graphExpression.Value);
    elseif strcmp(command, 'add')
      state = ti92GraphAddRow(state);
    else
      state = ti92GraphClearRow(state);
    end
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
  catch e
    ti92SetGraphPreview(state.controls.graphPreview, e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end

function state = ti92GraphAddRow(state)
  data = state.controls.graphFunctionTable.Data;
  row = find(cellfun(@isempty, data(:, 3)), 1);
  if isempty(row)
    row = size(data, 1) + 1;
    data(row, :) = {false, ['y', num2str(row)], '', 'Line'};
  end
  data{row, 1} = true;
  data{row, 3} = '0';
  state.controls.graphFunctionTable.Data = data;
  state.controls.graphFunctionRow.Value = row;
  state.controls.graphRowEnabled.Value = true;
  state.controls.graphStyle.Value = data{row, 4};
end

function state = ti92GraphClearRow(state)
  data = state.controls.graphFunctionTable.Data;
  row = round(state.controls.graphFunctionRow.Value);
  if row < 1 || row > size(data, 1)
    error('calculator:Ti:graphRow', 'Y= row is outside the editor.');
  end
  data{row, 1} = false;
  data{row, 3} = '';
  state.controls.graphFunctionTable.Data = data;
  state.controls.graphRowEnabled.Value = false;
end
%=============================================================================
