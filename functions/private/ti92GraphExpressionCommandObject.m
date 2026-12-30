%=============================================================================
function object = ti92GraphExpressionCommandObject(state, command, arguments)
  range = [state.controls.xMin.Value state.controls.xMax.Value];
  if any(strcmp(command, {'drawfunc', 'drawinv'}))
    ti92RequireGraphDrawingCount(arguments, 1, command);
    if strcmp(command, 'drawfunc')
      type = 'Function';
    else
      type = 'Inverse';
    end
    object = ti92CreateGraphDrawing(type, arguments{1}, mat2str(range), ...
    'Black', 'Solid', 1);
  elseif strcmp(command, 'drawparm')
    object = ti92ParametricCommandObject(arguments);
  elseif strcmp(command, 'drawpol')
    object = ti92PolarCommandObject(arguments);
  else
    object = ti92ShadeCommandObject(range, arguments);
  end
end

function object = ti92ParametricCommandObject(arguments)
  ti92RequireGraphDrawingCount(arguments, 2:5, 'DrawParm');
  first = ti92OptionalGraphDrawingScalar(arguments, 3, 0);
  last = ti92OptionalGraphDrawingScalar(arguments, 4, 2 * pi);
  step = ti92OptionalGraphDrawingScalar(arguments, 5, (last - first) / 100);
  ti92ValidateDrawingStep(first, last, step);
  secondary = [arguments{2}, ';', mat2str([first last step])];
  object = ti92CreateGraphDrawing('Parametric', arguments{1}, secondary, ...
  'Black', 'Solid', 1);
end

function object = ti92PolarCommandObject(arguments)
  ti92RequireGraphDrawingCount(arguments, 1:4, 'DrawPol');
  first = ti92OptionalGraphDrawingScalar(arguments, 2, 0);
  last = ti92OptionalGraphDrawingScalar(arguments, 3, 2 * pi);
  step = ti92OptionalGraphDrawingScalar(arguments, 4, (last - first) / 100);
  ti92ValidateDrawingStep(first, last, step);
  object = ti92CreateGraphDrawing('Polar', arguments{1}, ...
  mat2str([first last step]), 'Black', 'Solid', 1);
end

function object = ti92ShadeCommandObject(defaultRange, arguments)
  ti92RequireGraphDrawingCount(arguments, 2:6, 'Shade');
  first = ti92OptionalGraphDrawingScalar(arguments, 3, defaultRange(1));
  last = ti92OptionalGraphDrawingScalar(arguments, 4, defaultRange(2));
  pattern = ti92OptionalGraphDrawingScalar(arguments, 5, 1);
  resolution = ti92OptionalGraphDrawingScalar(arguments, 6, 2);
  if first >= last || ~any(pattern == 1:4) || resolution < 1 || ...
      resolution > 10 || resolution ~= round(resolution)
    error('calculator:Ti:graphDrawingArgumentsShadeBoundsPatternResolution', 'Shade bounds, pattern, or resolution are invalid.');
  end
  secondary = [arguments{2}, ';', mat2str([first last pattern resolution])];
  object = ti92CreateGraphDrawing('Shade', arguments{1}, secondary, ...
  'Black', 'Solid', 1);
end

function value = ti92OptionalGraphDrawingScalar(arguments, index, defaultValue)
  value = defaultValue;
  if numel(arguments) >= index && ~isempty(arguments{index})
    values = ti92GraphDrawingScalars(arguments, index, 1);
    value = values(1);
  end
end

function ti92ValidateDrawingStep(first, last, step)
  if first >= last || step <= 0 || ~isfinite(step)
    error('calculator:Ti:graphDrawingArgumentsDrawingRangeStepFinite', 'Drawing range and step must be finite and increasing.');
  end
end
%=============================================================================
