%=============================================================================
function state = ti92ApplyGraphTextCommand(state, command, arguments)
  ti92RequireGraphDrawingCount(arguments, 3, command);
  label = ti92GraphDrawingTextArgument(arguments{1});
  coordinates = ti92GraphDrawingScalars(arguments, 2, 2);
  if strcmp(command, 'pxltext')
    primary = mat2str(coordinates);
    type = 'PixelText';
  else
    primary = mat2str(coordinates);
    type = 'Text';
  end
  object = ti92CreateGraphDrawing(type, primary, label, 'Black', 'Solid', 1);
  state.graphDrawObjects(end + 1) = object;
end
%=============================================================================
