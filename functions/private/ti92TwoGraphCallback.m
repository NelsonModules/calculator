%=============================================================================
function ti92TwoGraphCallback(source, event, action)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  try
    if strcmp(action, 'plotboth')
      state = ti92PlotTwoGraph(state, 1);
      state = ti92PlotTwoGraph(state, 2);
    elseif startsWith(action, 'plot')
      state = ti92PlotTwoGraph(state, str2double(action(end)));
    elseif startsWith(action, 'select')
      state = ti92UpdateTwoGraphSelection(state, str2double(action(end)));
    elseif strcmp(action, 'copy12')
      state = ti92CopyTwoGraph(state, 1, 2);
    elseif strcmp(action, 'copy21')
      state = ti92CopyTwoGraph(state, 2, 1);
    elseif strcmp(action, 'swap')
      state = ti92SwapTwoGraphs(state);
    elseif strcmp(action, 'fromy')
      state = ti92TransferTwoGraph(state, true);
    elseif strcmp(action, 'toy')
      state = ti92TransferTwoGraph(state, false);
    end
    state.controls.status.Text = ti92StatusText(state, '2GRAPH');
  catch e
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    state.controls.twoGraphStatus.Text = e.message;
  end
  fig.UserData = state;
end

function state = ti92PlotTwoGraph(state, index)
  [expression, bounds] = ti92TwoGraphValues(state.controls, index);
  imageData = ti92RenderTwoGraphImage(expression, bounds, state, index);
  state.controls.(['twoGraphCanvas', num2str(index)]).Icon = imageData;
  state = ti92UpdateTwoGraphSelection(state, index);
end

function state = ti92CopyTwoGraph(state, source, target)
  sourceSuffix = num2str(source);
  targetSuffix = num2str(target);
  names = {'Expression', 'XMin', 'XMax', 'YMin', 'YMax'};
  for k = 1:numel(names)
    state.controls.(['twoGraph', names{k}, targetSuffix]).Value = ...
    state.controls.(['twoGraph', names{k}, sourceSuffix]).Value;
  end
  state.controls.(['twoGraphCanvas', targetSuffix]).Icon = ...
  state.controls.(['twoGraphCanvas', sourceSuffix]).Icon;
  state = ti92UpdateTwoGraphSelection(state, target);
end

function state = ti92SwapTwoGraphs(state)
  names = {'Expression', 'XMin', 'XMax', 'YMin', 'YMax'};
  for k = 1:numel(names)
    first = state.controls.(['twoGraph', names{k}, '1']).Value;
    state.controls.(['twoGraph', names{k}, '1']).Value = ...
    state.controls.(['twoGraph', names{k}, '2']).Value;
    state.controls.(['twoGraph', names{k}, '2']).Value = first;
  end
  first = state.controls.twoGraphCanvas1.Icon;
  state.controls.twoGraphCanvas1.Icon = state.controls.twoGraphCanvas2.Icon;
  state.controls.twoGraphCanvas2.Icon = first;
  state = ti92UpdateTwoGraphSelection(state, 3 - state.twoGraphActive);
end

function state = ti92TransferTwoGraph(state, fromY)
  suffix = num2str(state.twoGraphActive);
  if fromY
    state.controls.(['twoGraphExpression', suffix]).Value = ...
    state.controls.graphExpression.Value;
  else
    state.controls.graphExpression.Value = ...
    state.controls.(['twoGraphExpression', suffix]).Value;
  end
end
%=============================================================================
