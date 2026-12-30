%=============================================================================
function object = ti92GraphPixelCommandObject(command, arguments)
  if strcmp(command, 'pxlline')
    ti92RequireGraphDrawingCount(arguments, [4 5], 'PxlLine');
    values = ti92GraphDrawingScalars(arguments, 1, 4);
    mode = ti92PixelCommandMode(arguments, 5);
    object = ti92CreateGraphDrawing('PixelLine', mat2str(values(1:2)), ...
    mat2str(values(3:4)), 'Black', 'Solid', mode);
  elseif strcmp(command, 'pxlcrcl')
    ti92RequireGraphDrawingCount(arguments, [3 4], 'PxlCrcl');
    values = ti92GraphDrawingScalars(arguments, 1, 3);
    mode = ti92PixelCommandMode(arguments, 4);
    object = ti92CreateGraphDrawing('PixelCircle', mat2str(values(1:2)), ...
    num2str(values(3), 17), 'Black', 'Solid', mode);
  else
    ti92RequireGraphDrawingCount(arguments, [1 2], command);
    value = ti92GraphDrawingScalars(arguments, 1, 1);
    mode = ti92PixelCommandMode(arguments, 2);
    if strcmp(command, 'pxlhorz')
      type = 'PixelHorizontal';
    else
      type = 'PixelVertical';
    end
    object = ti92CreateGraphDrawing(type, num2str(value, 17), '', ...
    'Black', 'Solid', mode);
  end
end

function mode = ti92PixelCommandMode(arguments, index)
  mode = 1;
  if numel(arguments) >= index
    mode = ti92GraphDrawingModeValue( ...
    ti92GraphDrawingArgumentValue(arguments{index}));
  end
end
%=============================================================================
