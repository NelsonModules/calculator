%=============================================================================
function ti92GraphDrawingTypeChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  controls = state.controls;
  values = ti92GraphDrawingTypeDefaults(char(controls.graphDrawType.Value));
  controls.graphDrawPrimaryLabel.Text = values{1};
  controls.graphDrawPrimary.Value = values{2};
  controls.graphDrawSecondaryLabel.Text = values{3};
  controls.graphDrawSecondary.Value = values{4};
  controls.graphDrawHint.Text = values{5};
  state.controls = controls;
  fig.UserData = state;
end

function values = ti92GraphDrawingTypeDefaults(type)
  if strcmp(type, 'Line')
    values = {'Point A', '[-5 -2]', 'Point B', '[5 2]', 'Two endpoints [x y].'};
  elseif strcmp(type, 'Circle')
    values = {'Center', '[0 0]', 'Radius', '3', 'Center [x y] and radius.'};
  elseif strcmp(type, 'Text')
    values = {'Position', '[0 0]', 'Label', 'note', 'Position [x y] and text.'};
  elseif strcmp(type, 'Horizontal')
    values = {'y =', '2', '', '', 'Horizontal line in window coordinates.'};
  elseif strcmp(type, 'Vertical')
    values = {'x =', '-2', '', '', 'Vertical line in window coordinates.'};
  elseif strcmp(type, 'Point')
    values = {'Position', '[0 0]', '', '', 'Single point in window coordinates.'};
  elseif strcmp(type, 'Function')
    values = {'y =', 'sin(2*x)', 'Range', '[-10 10]', 'Expression and x range.'};
  elseif strcmp(type, 'Inverse')
    values = {'y =', 'x.^3', 'Range', '[-2 2]', 'Draw x = f(y).'};
  elseif strcmp(type, 'Tangent')
    values = {'y =', 'sin(x)', 'At x', '0', 'Numerical tangent at x.'};
  elseif strcmp(type, 'Slope')
    values = {'Point', '[0 0]', 'Slope', '1', 'Line through [x y] with slope.'};
  elseif strcmp(type, 'Parametric')
    values = {'x(t)', '4*cos(t)', 'y(t); range', '3*sin(t);[0 2*pi]', ...
      'Parametric pair and t range.'};
  elseif strcmp(type, 'Polar')
    values = {'r(q)', '5*cos(3*q)', 'q range', '[0 2*pi]', 'Polar expression.'};
  elseif strcmp(type, 'Shade')
    values = {'Lower', 'sin(x)', 'Upper; range', 'cos(x);[-5 5]', ...
      'Shade where lower < upper.'};
  elseif strcmp(type, 'Pixel')
    values = {'[row col]', '[51 119]', '', '', 'TI-92 grid: row 0..102, col 0..238.'};
  elseif strcmp(type, 'PixelLine')
    values = {'Pixel A', '[80 20]', 'Pixel B', '[30 150]', 'Line in TI-92 pixels.'};
  elseif strcmp(type, 'PixelCircle')
    values = {'Center', '[50 119]', 'Radius', '30', 'Circle in TI-92 pixels.'};
  elseif strcmp(type, 'PixelHorizontal')
    values = {'Row', '51', '', '', 'Horizontal line on row 0..102.'};
  elseif strcmp(type, 'PixelVertical')
    values = {'Column', '119', '', '', 'Vertical line on column 0..238.'};
  else
    values = {'[row col]', '[20 50]', 'Label', 'sample', 'Text in TI-92 pixels.'};
  end
end
%=============================================================================
