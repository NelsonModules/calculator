%=============================================================================
function ti92PlotTableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [state, ok, text, values] = ti92CurrentTableData(state);
  if ~ok
    state.controls.tableMessage.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  else
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    ti92PlotGraphModeTable(ax, values, state.graphMode);
    ti92ApplyGraphFormat(ax, state, strcmp(state.graphMode, 'Polar'));
    if ~any(strcmp(state.graphMode, {'Parametric', 'Polar', '3D'}))
      xlabel(ax, char(state.controls.tableOutput.ColumnName{1}));
    end
    title(ax, char(state.controls.tableExpression.Value));
    state.controls.tableMessage.Text = [num2str(size(values, 1)), ' rows plotted'];
    state.controls.status.Text = ti92StatusText(state, 'TABLE');
    ti92RefreshPlotViewer(state, 'graph');
  end
  fig . UserData = state;
end
%=============================================================================
