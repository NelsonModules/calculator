%=============================================================================
function [object, item] = ...
    ti92CreateGraphDrawing(type, primary, secondary, color, style, mode)
  if nargin < 6
    mode = 1;
  end
  type = char(type);
  primary = strtrim(char(primary));
  secondary = strtrim(char(secondary));
  color = char(color);
  style = char(style);
  validTypes = {'Line', 'Circle', 'Text', 'Horizontal', 'Vertical', ...
    'Point', 'Function', 'Inverse', 'Tangent', 'Slope', 'Parametric', ...
    'Polar', 'Shade', 'Pixel', 'PixelLine', 'PixelCircle', ...
    'PixelHorizontal', 'PixelVertical', 'PixelText'};
  validColors = {'Black', 'Blue', 'Red', 'Green', 'Magenta', 'Cyan', 'Orange'};
  validStyles = {'Solid', 'Dashed', 'Dotted', 'Dash-dot'};
  mode = ti92GraphDrawingModeValue(mode);
  if ~any(strcmp(type, validTypes))
    error('calculator:Ti:graphDrawingType', 'Unknown graph drawing type.');
  end
  if ~any(strcmp(color, validColors)) || ~any(strcmp(style, validStyles))
    error('calculator:Ti:graphDrawingStyle', 'Invalid drawing color or style.');
  end
  if isempty(primary)
    error('calculator:Ti:graphDrawingInputPrimaryDrawingValueRequired', 'The primary drawing value is required.');
  end
  ti92ValidateGraphDrawingInput(type, primary, secondary);
  object = struct('type', type, 'primary', primary, ...
  'secondary', secondary, 'color', color, 'style', style, 'mode', mode);
  item = [type, ': ', ti92GraphDrawingShortText(primary, 24), ...
    ti92GraphDrawingModeSuffix(mode)];
end

function ti92ValidateGraphDrawingInput(type, primary, secondary)
  if strcmp(type, 'Line')
    ti92GraphDrawingVector(primary, 'Point A');
    ti92GraphDrawingVector(secondary, 'Point B');
  elseif strcmp(type, 'Circle')
    ti92GraphDrawingVector(primary, 'Center');
    ti92PositiveScalar(secondary, 'Radius');
  elseif any(strcmp(type, {'Text', 'Point'}))
    ti92GraphDrawingVector(primary, 'Position');
    if strcmp(type, 'Text') && isempty(secondary)
      error('calculator:Ti:graphDrawingTextTextLabelRequired', 'A text label is required.');
    end
  elseif any(strcmp(type, {'Horizontal', 'Vertical'}))
    ti92FiniteScalar(primary, 'Coordinate');
  elseif any(strcmp(type, {'Function', 'Inverse', 'Polar'}))
    range = ti92GraphDrawingRange(secondary);
    if strcmp(type, 'Polar')
      ti92GraphVariableValues(primary, 'q', linspace(range(1), range(2), 5));
    else
      ti92GraphSampleValues(primary, linspace(range(1), range(2), 5));
    end
  elseif strcmp(type, 'Tangent')
    x = ti92FiniteScalar(secondary, 'Tangent point');
    ti92GraphSampleValues(primary, x + [-1e-5 0 1e-5]);
  elseif strcmp(type, 'Slope')
    ti92GraphDrawingVector(primary, 'Point');
    ti92FiniteScalar(secondary, 'Slope');
  elseif strcmp(type, 'Parametric')
    ti92ValidateParametric(primary, secondary);
  elseif strcmp(type, 'Shade')
    ti92ValidateShade(primary, secondary);
  else
    ti92ValidatePixelDrawing(type, primary, secondary);
  end
end

function ti92ValidateParametric(primary, secondary)
  parts = ti92SplitArguments(secondary, ';');
  if isempty(parts) || isempty(parts{1})
    error('calculator:Ti:graphDrawingInputParametricYExpressionRequired', 'A parametric y expression is required.');
  end
  range = [0 2 * pi];
  if numel(parts) > 1
    range = ti92GraphDrawingRange(parts{2});
  end
  samples = linspace(range(1), range(2), 5);
  ti92GraphVariableValues(primary, 't', samples);
  ti92GraphVariableValues(parts{1}, 't', samples);
end

function ti92ValidateShade(primary, secondary)
  parts = ti92SplitArguments(secondary, ';');
  if isempty(parts) || isempty(parts{1})
    error('calculator:Ti:graphDrawingInputSecondShadeExpressionRequired', 'A second shade expression is required.');
  end
  range = [-10 10];
  if numel(parts) > 1
    range = ti92GraphDrawingRange(parts{2});
  end
  samples = linspace(range(1), range(2), 5);
  ti92GraphSampleValues(primary, samples);
  ti92GraphSampleValues(parts{1}, samples);
end

function ti92ValidatePixelDrawing(type, primary, secondary)
  if any(strcmp(type, {'Pixel', 'PixelText'}))
    ti92PixelPoint(ti92GraphDrawingVector(primary, 'Pixel'));
    if strcmp(type, 'PixelText') && isempty(secondary)
      error('calculator:Ti:graphDrawingTextPixelTextLabelRequired', 'A pixel text label is required.');
    end
  elseif strcmp(type, 'PixelLine')
    ti92PixelPoint(ti92GraphDrawingVector(primary, 'Pixel A'));
    ti92PixelPoint(ti92GraphDrawingVector(secondary, 'Pixel B'));
  elseif strcmp(type, 'PixelCircle')
    ti92PixelPoint(ti92GraphDrawingVector(primary, 'Pixel center'));
    ti92PositiveScalar(secondary, 'Pixel radius');
  elseif strcmp(type, 'PixelHorizontal')
    ti92PixelPoint([ti92FiniteScalar(primary, 'Pixel row') 0]);
  else
    ti92PixelPoint([0 ti92FiniteScalar(primary, 'Pixel column')]);
  end
end

function value = ti92GraphDrawingVector(expression, name)
  value = eval(expression);
  if ~isnumeric(value) || numel(value) ~= 2 || any(~isfinite(value(:)))
    error('calculator:Ti:graphDrawingPointSContainTwoFinite', '%s must contain two finite values.', name);
  end
  value = reshape(value, 1, 2);
end

function value = ti92FiniteScalar(expression, name)
  value = eval(expression);
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value)
    error('calculator:Ti:graphDrawingPointSFiniteScalar', '%s must be a finite scalar.', name);
  end
  value = double(value);
end

function value = ti92PositiveScalar(expression, name)
  value = ti92FiniteScalar(expression, name);
  if value <= 0
    error('calculator:Ti:graphDrawingRadius', '%s must be a positive finite scalar.', name);
  end
end

function ti92PixelPoint(point)
  if point(1) < 0 || point(1) > 102 || point(2) < 0 || point(2) > 238 || ...
      any(point ~= round(point))
    error('calculator:Ti:graphDrawingPixelPixelCoordinatesIntegersRow', 'Pixel coordinates must be integers with row 0..102 and column 0..238.');
  end
end

function range = ti92GraphDrawingRange(expression)
  range = eval(expression);
  if ~isnumeric(range) || numel(range) < 2 || any(~isfinite(range(:))) || ...
      range(1) >= range(2)
    error('calculator:Ti:graphDrawingRange', 'Range must contain two finite increasing values.');
  end
  range = reshape(range, 1, []);
end

function text = ti92GraphDrawingShortText(text, limit)
  if length(text) > limit
    text = [text(1:limit - 3), '...'];
  end
end

function suffix = ti92GraphDrawingModeSuffix(mode)
  suffix = '';
  if mode == 0
    suffix = ' [erase]';
  elseif mode == -1
    suffix = ' [invert]';
  end
end
%=============================================================================
