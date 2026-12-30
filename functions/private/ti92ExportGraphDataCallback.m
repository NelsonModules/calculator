%=============================================================================
function ti92ExportGraphDataCallback(source, event)
  sourceFigure = ancestor(source, 'figure');
  mainFigure = ti92PlotViewerMainFigure(sourceFigure);
  state = mainFigure.UserData;
  [file, path] = uiputfile({'*.csv', 'CSV data'}, ...
  'Export graph samples', 'ti92_graph.csv');
  if isequal(file, 0)
    return
  end
  try
    ti92WriteGraphCsv(fullfile(path, file), state);
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
  catch e
    state = ti92AppendHistory(state, 'graph export', e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  mainFigure.UserData = state;
end
%=============================================================================
