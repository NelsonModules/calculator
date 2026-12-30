%=============================================================================
function state = ti92ConfigureTableForGraphMode(state)
  mode = state.graphMode;
  modeChanged = ~isfield(state, 'tableGraphMode') || ...
  ~strcmp(state.tableGraphMode, mode);
  if modeChanged
    state.tableData = [];
    state.controls.tableOutput.Data = zeros(0, 2);
    state.controls.tableOutput.ColumnName = {'x', 'y'};
    state.controls.tableMessage.Text = 'Graph mode changed. Generate a new table.';
    state.tableGraphMode = mode;
  end
  state.controls.tableTitle.Text = [mode, ' table'];
  state.controls.tableManualLabel.Text = ti92TableIndependentName(mode);
  state.controls.tableExpression.Editable = 'off';
  state.controls.tableSendToGraph.Enable = 'off';
  if strcmp(mode, 'Function')
    state.controls.tableExpression.Value = state.controls.graphExpression.Value;
    state.controls.tableExpression.Editable = 'on';
    state.controls.tableSendToGraph.Enable = 'on';
  elseif any(strcmp(mode, {'Parametric', 'Polar', 'Differential Eq.'}))
    first = state.controls.advancedStart.Value;
    last = state.controls.advancedEnd.Value;
    if modeChanged
      state.controls.tableStart.Value = first;
      state.controls.tableEnd.Value = last;
      state.controls.tableStep.Value = ti92SuggestedTableStep(first, last);
    end
    expression1 = char(state.controls.advancedExpression1.Value);
    expression2 = char(state.controls.advancedExpression2.Value);
    if strcmp(mode, 'Parametric')
      state.controls.tableExpression.Value = [expression1, '; ', expression2];
    elseif strcmp(mode, 'Differential Eq.')
      state.controls.tableExpression.Value = [expression1, '; y0=', expression2];
    else
      state.controls.tableExpression.Value = expression1;
    end
  elseif strcmp(mode, 'Sequence')
    if modeChanged
      state.controls.tableStart.Value = state.controls.sequenceFirst.Value;
      state.controls.tableEnd.Value = state.controls.sequenceLast.Value;
      state.controls.tableStep.Value = 1;
    end
    state.controls.tableExpression.Value = state.controls.sequenceExpression.Value;
  else
    range = state.controls.surfaceRange.Value;
    if modeChanged
      state.controls.tableStart.Value = -range;
      state.controls.tableEnd.Value = range;
      state.controls.tableStep.Value = ti92SuggestedTableStep(-range, range);
    end
    state.controls.tableExpression.Value = state.controls.surfaceExpression.Value;
  end
  if any(strcmp(mode, {'Differential Eq.', '3D'})) && ...
      strcmp(state.controls.tableMode.Value, 'Manual')
    state.controls.tableMode.Value = 'Automatic';
    state.controls = ti92ConfigureTableMode(state.controls, 'Automatic');
  end
end

function name = ti92TableIndependentName(mode)
  name = 'x';
  if strcmp(mode, 'Parametric') || strcmp(mode, 'Differential Eq.')
    name = 't';
  elseif strcmp(mode, 'Polar')
    name = 'q';
  elseif strcmp(mode, 'Sequence')
    name = 'n';
  end
end

function step = ti92SuggestedTableStep(first, last)
  step = (last - first) / 20;
  if step == 0
    step = 1;
  end
end
%=============================================================================
