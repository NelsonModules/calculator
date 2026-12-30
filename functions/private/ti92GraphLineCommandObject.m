%=============================================================================
function object = ti92GraphLineCommandObject(state, command, arguments)
  if strcmp(command, 'line')
    ti92RequireGraphDrawingCount(arguments, [4 5], 'Line');
    values = ti92GraphDrawingScalars(arguments, 1, 4);
    mode = ti92OptionalGraphDrawingMode(arguments, 5);
    object = ti92CreateGraphDrawing('Line', mat2str(values(1:2)), ...
    mat2str(values(3:4)), 'Black', 'Solid', mode);
  elseif strcmp(command, 'circle')
    ti92RequireGraphDrawingCount(arguments, [3 4], 'Circle');
    values = ti92GraphDrawingScalars(arguments, 1, 3);
    mode = ti92OptionalGraphDrawingMode(arguments, 4);
    object = ti92CreateGraphDrawing('Circle', mat2str(values(1:2)), ...
    num2str(values(3), 17), 'Black', 'Solid', mode);
  elseif any(strcmp(command, {'linehorz', 'linevert'}))
    ti92RequireGraphDrawingCount(arguments, [1 2], command);
    value = ti92GraphDrawingScalars(arguments, 1, 1);
    mode = ti92OptionalGraphDrawingMode(arguments, 2);
    if strcmp(command, 'linehorz')
      type = 'Horizontal';
    else
      type = 'Vertical';
    end
    object = ti92CreateGraphDrawing(type, num2str(value, 17), '', ...
    'Black', 'Solid', mode);
  elseif strcmp(command, 'linetan')
    ti92RequireGraphDrawingCount(arguments, 2, 'LineTan');
    value = ti92GraphDrawingScalars(arguments, 2, 1);
    object = ti92CreateGraphDrawing('Tangent', arguments{1}, ...
    num2str(value, 17), 'Black', 'Solid', 1);
  else
    ti92RequireGraphDrawingCount(arguments, 3, 'DrawSlp');
    values = ti92GraphDrawingScalars(arguments, 1, 3);
    object = ti92CreateGraphDrawing('Slope', mat2str(values(1:2)), ...
    num2str(values(3), 17), 'Black', 'Solid', 1);
  end
end

function mode = ti92OptionalGraphDrawingMode(arguments, index)
  mode = 1;
  if numel(arguments) >= index
    value = ti92GraphDrawingArgumentValue(arguments{index});
    mode = ti92GraphDrawingModeValue(value);
  end
end
%=============================================================================
