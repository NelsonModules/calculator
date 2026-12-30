%=============================================================================
function ti92SurfaceFigureKeyPress(source, event)
  key = lower(char(event.Key));
  if strcmp(key, 'leftarrow')
    action = 'left';
  elseif strcmp(key, 'rightarrow')
    action = 'right';
  elseif strcmp(key, 'uparrow')
    action = 'up';
  elseif strcmp(key, 'downarrow')
    action = 'down';
  elseif strcmp(key, 'r') || strcmp(key, 'home')
    action = 'home';
  else
    return
  end
  ti92SurfaceViewCommand(source, action);
end
%=============================================================================
