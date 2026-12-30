%=============================================================================
function ti92GeometryPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    objects = state.geometryObjects;
    if isempty(objects)
      [ok, text, objects] = ti92GeometryAddObject(objects, 'Segment AB', ...
      state.controls.geometryA.Value, state.controls.geometryB.Value, 0);
      if ok
        [ok, text, objects] = ti92GeometryAddObject(objects, ...
        'Circle A through B', state.controls.geometryA.Value, ...
        state.controls.geometryB.Value, 0);
      end
      if ~ok
        error('calculator:Ti:geometryPlot', text);
      end
    end
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    curves = ti92GeometryObjectCurves(objects);
    colors = lines(max(1, numel(curves)));
    hold(ax, 'on');
    for k = 1:numel(curves)
      curve = curves{k};
      if size(curve, 1) == 1
        plot(ax, curve(1), curve(2), 'o', 'MarkerSize', 7, ...
        'MarkerFaceColor', colors(k, :), 'Color', colors(k, :));
      elseif strcmp(objects(k).type, 'Vector AB')
        direction = objects(k).b - objects(k).a;
        quiver(ax, objects(k).a(1), objects(k).a(2), direction(1), direction(2), ...
        0, 'LineWidth', 1.5, 'Color', colors(k, :));
      elseif size(curve, 1) > 20
        plot(ax, curve(:, 1), curve(:, 2), '-', 'LineWidth', 1.4, ...
        'Color', colors(k, :));
      else
        plot(ax, curve(:, 1), curve(:, 2), '-o', 'LineWidth', 1.4, ...
        'MarkerSize', 3, 'Color', colors(k, :));
      end
    end
    hold(ax, 'off');
    axis(ax, 'equal');
    grid(ax, 'on');
    title(ax, ['Geometry workspace - ', num2str(numel(objects)), ' objects']);
    state.controls.geometryOutput.Value = { ...
    ['Rendered ', num2str(numel(objects)), ' construction objects.']};
    state.controls.status.Text = ti92StatusText(state, 'GEOM');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.geometryOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
