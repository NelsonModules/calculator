%=============================================================================
function ti92Plot3DCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  range = state.controls.surfaceRange.Value;
  expression = char(state.controls.surfaceExpression.Value);

  try
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'surface');
    v = linspace(-range, range, 70);
    [x, y] = meshgrid(v, v);
    z = eval(expression);
    state.graphSampleData = [x(:), y(:), z(:)];
    ti92RenderSurfaceStyle(ax, x, y, z, state.graphEnvironment);
    title(ax, ['z = ', expression]);
    state.surfaceView = [-37.5 30];
    view(ax, state.surfaceView);
    if state.graphEnvironment.zmin < state.graphEnvironment.zmax
      zlim(ax, [state.graphEnvironment.zmin state.graphEnvironment.zmax]);
    end
    ti92ApplyGraphFormat(ax, state, false);
    state.controls.status.Text = ti92StatusText(state, '3D');
    ti92RefreshPlotViewer(state, 'surface');
  catch e
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    state = ti92AppendHistory(state, ['3d: ', expression], e.message);
  end

  fig . UserData = state;
end

function ti92RenderSurfaceStyle(ax, x, y, z, environment)
  style = environment.surfaceStyle;
  if strcmp(style, 'Wire Frame')
    surf(ax, x, y, z, 'FaceColor', 'none', 'EdgeColor', [0.12 0.22 0.18]);
  elseif strcmp(style, 'Contour Levels')
    contour3(ax, x, y, z, environment.ncontour, 'LineWidth', 1.2);
  elseif strcmp(style, 'Wire and Contour')
    surf(ax, x, y, z, 'FaceAlpha', 0.25, 'EdgeColor', [0.15 0.24 0.20]);
    hold(ax, 'on');
    contour3(ax, x, y, z, environment.ncontour, 'LineWidth', 1.2);
    hold(ax, 'off');
  elseif strcmp(style, 'Implicit Plot')
    contour3(ax, x, y, z, [0 0], 'LineWidth', 1.8);
  else
    surf(ax, x, y, z, 'EdgeColor', 'none');
  end
end
%=============================================================================
