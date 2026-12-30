%=============================================================================
function ti92Plot2DCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  expression = char(state.controls.graphExpression.Value);
  try
    hasStatPlots = ti92HasEnabledStatPlots(state);
    [state, expressions, labels, styles] = ...
    ti92PrepareGraphSeries(state, hasStatPlots);
    [xmin, xmax, ymin, ymax] = ti92GraphLimits(state.controls);
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    xlim(ax, [xmin xmax]);
    ylim(ax, [ymin ymax]);
    x = linspace(xmin, xmax, 600);
    traceX = {};
    traceY = {};
    hold(ax, 'on');
    for k = 1:numel(expressions)
      y = ti92GraphSampleValues(expressions{k}, x);
      ti92PlotGraphSeries(ax, x, y, styles{k});
      traceX{end + 1} = x;
      traceY{end + 1} = y;
    end
    [statLabels, statData] = ti92RenderStatPlots(ax, state);
    hold(ax, 'off');
    title(ax, 'Function graph');
    xlim(ax, [xmin xmax]);
    ylim(ax, [ymin ymax]);
    allLabels = [labels statLabels];
    if ~isempty(allLabels)
      graphLegend = legend(ax, allLabels);
      graphLegend.AutoUpdate = 'off';
    end
    ti92RenderGraphDrawings(ax, state.graphDrawObjects, [xmin xmax]);
    ti92ApplyGraphFormat(ax, state, false);
    state = ti92StoreGraphTrace(state, traceX, traceY, labels, ...
    xmin, xmax, ymin, ymax);
    state.graphSampleData = ti92MergeGraphSampleData( ...
    ti92TraceSampleData(traceX, traceY), statData);
    ti92SetControlText(state.controls.graphTraceLabel, 'TRACE ready');
    preview = ti92GraphPreviewText( ...
    numel(expressions), numel(statLabels), numel(state.graphDrawObjects));
    ti92SetGraphPreview(state.controls.graphPreview, preview);
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    ti92SetGraphPreview(state.controls.graphPreview, e.message);
    state = ti92AppendHistory(state, ['graph: ', expression], e.message);
  end
  fig.UserData = state;
end

function text = ti92GraphPreviewText(functionCount, statPlotCount, drawingCount)
  if statPlotCount == 0
    text = [num2str(functionCount), ' function(s), ', ...
    num2str(drawingCount), ' drawing(s) plotted.'];
  else
    text = [num2str(functionCount), ' function(s), ', ...
    num2str(statPlotCount), ' stat plot(s), ', ...
    num2str(drawingCount), ' drawing(s) plotted.'];
  end
end

function [xmin, xmax, ymin, ymax] = ti92GraphLimits(controls)
  xmin = controls.xMin.Value;
  xmax = controls.xMax.Value;
  ymin = controls.yMin.Value;
  ymax = controls.yMax.Value;
  if any(~isfinite([xmin xmax ymin ymax])) || xmin >= xmax || ymin >= ymax
    error('calculator:Ti:graphWindow', 'Graph bounds must be finite and increasing.');
  end
end

function state = ti92StoreGraphTrace(state, traceX, traceY, labels, ...
  xmin, xmax, ymin, ymax)
  state.graphTraceX = traceX;
  state.graphTraceY = traceY;
  state.graphTraceFunction = 1;
  if isempty(traceX)
    state.graphTraceIndex = 1;
  else
    state.graphTraceIndex = max(1, round(numel(traceX{1}) / 2));
  end
  state.graphTraceLabels = labels;
  state.controls.graphTangentLine = [];
  state.graphOriginalXLim = [xmin xmax];
  state.graphOriginalYLim = [ymin ymax];
end
%=============================================================================
