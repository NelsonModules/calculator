%=============================================================================
function state = ti92RestoreGraphSession(state, graph)
  state.controls.graphExpression.Value = graph.expression;
  state.controls.xMin.Value = graph.xmin;
  state.controls.xMax.Value = graph.xmax;
  state.controls.yMin.Value = graph.ymin;
  state.controls.yMax.Value = graph.ymax;
  state.controls.graphStyle.Value = graph.style;
  if isfield(graph, 'databaseName')
    state.controls.graphDatabaseName.Value = graph.databaseName;
  else
    state.controls.graphDatabaseName.Value = 'gdb1';
  end
  if isfield(graph, 'grid')
    state.controls.graphGrid.Value = graph.grid;
  else
    state.controls.graphGrid.Value = true;
  end
  if isfield(graph, 'axesVisible')
    state.controls.graphAxesVisible.Value = graph.axesVisible;
  else
    state.controls.graphAxesVisible.Value = true;
  end
  if isfield(graph, 'equalAspect')
    state.controls.graphEqual.Value = graph.equalAspect;
  else
    state.controls.graphEqual.Value = false;
  end
  state.graphZoomPrevious = [];
  if isfield(graph, 'sampleData')
    state.graphSampleData = graph.sampleData;
  else
    state.graphSampleData = [];
  end
  if isfield(graph, 'zoomStored')
    state.graphZoomStored = graph.zoomStored;
  else
    state.graphZoomStored = [];
  end
  if isfield(graph, 'environment')
    state.graphEnvironment = ti92MergeGraphEnvironment(graph.environment);
  elseif ~isfield(state, 'graphEnvironment')
    state.graphEnvironment = ti92DefaultGraphEnvironment();
  end
  if isfield(graph, 'functions')
    state.controls.graphFunctionTable.Data = graph.functions;
  else
    state.controls.graphFunctionTable.Data = ti92GraphFunctionsFromExpression( ...
    graph.expression, state.controls.graphFunctionTable.Data, graph.style);
  end
  if isfield(graph, 'drawings')
    state.graphDrawObjects = ti92ValidateGraphDrawings(graph.drawings);
  else
    state.graphDrawObjects = struct('type', {}, 'primary', {}, ...
    'secondary', {}, 'color', {}, 'style', {}, 'mode', {});
  end
  state.controls.graphDrawList.Items = ...
  ti92GraphDrawingObjectItems(state.graphDrawObjects);
  state.controls.graphDrawList.Value = state.controls.graphDrawList.Items{1};
  state.controls.graphRowEnabled.Value = ...
  state.controls.graphFunctionTable.Data{1, 1};
  state.graphQuickSnapshot = char(graph.expression);
end
%=============================================================================
