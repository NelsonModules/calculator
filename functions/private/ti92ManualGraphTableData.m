%=============================================================================
function [state, ok, text, values, columns] = ti92ManualGraphTableData(state)
  values = state.tableData;
  columns = state.controls.tableOutput.ColumnName;
  if any(strcmp(state.graphMode, {'Differential Eq.', '3D'}))
    ok = false;
    text = 'Independent Ask is unavailable in this graph mode.';
    return
  end
  range = [state.controls.tableStart.Value, state.controls.tableEnd.Value, ...
    state.controls.tableStep.Value];
  graphLink = state.tableGraphLink;
  independent = state.controls.tableManualX.Value;
  state.controls.tableStart.Value = independent;
  state.controls.tableEnd.Value = independent;
  state.controls.tableStep.Value = 1;
  state.tableGraphLink = false;
  [state, ok, text, row, generatedColumns] = ti92GenerateGraphModeTable(state);
  state.controls.tableStart.Value = range(1);
  state.controls.tableEnd.Value = range(2);
  state.controls.tableStep.Value = range(3);
  state.tableGraphLink = graphLink;
  if ~ok
    return
  end
  if isempty(values) || size(values, 2) ~= size(row, 2)
    values = zeros(0, size(row, 2));
  end
  match = find(values(:, 1) == independent, 1);
  if isempty(match)
    if size(values, 1) >= 500
      ok = false;
      text = 'Table is limited to 500 rows.';
      return
    end
    values(end + 1, :) = row;
    values = sortrows(values, 1);
    text = 'Manual table row added.';
  else
    values(match, :) = row;
    text = 'Manual table row replaced.';
  end
  columns = generatedColumns;
end
%=============================================================================
