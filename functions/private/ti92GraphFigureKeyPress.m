%=============================================================================
function ti92GraphFigureKeyPress(source, event)
  key = lower(char(event.Key));
  if any(strcmp(key, {'escape', 'n'})) && ti92CancelZoomBox(source)
    return
  end
  if strcmp(key, 'leftarrow')
    action = 'previous';
  elseif strcmp(key, 'rightarrow')
    action = 'next';
  elseif strcmp(key, 'uparrow') || strcmp(key, 'add') || strcmp(key, 'equal')
    action = 'in';
  elseif strcmp(key, 'downarrow') || strcmp(key, 'subtract') || strcmp(key, 'hyphen')
    action = 'out';
  elseif strcmp(key, 'n')
    action = 'function';
  elseif strcmp(key, 'r')
    action = 'reset';
  else
    return
  end
  ti92GraphWindowCommand(source, action);
end
%=============================================================================
