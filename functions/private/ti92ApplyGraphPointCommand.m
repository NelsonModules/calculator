%=============================================================================
function state = ti92ApplyGraphPointCommand(state, command, arguments)
  points = ti92GraphCommandPoints(state, command, arguments);
  if endsWith(command, 'on')
    mode = 1;
  elseif endsWith(command, 'off')
    mode = 0;
  else
    mode = -1;
  end
  for k = 1:size(points, 1)
    primary = mat2str(points(k, :));
    object = ti92CreateGraphDrawing('Pixel', primary, '', 'Black', 'Solid', mode);
    state.graphDrawObjects(end + 1) = object;
  end
end
%=============================================================================
