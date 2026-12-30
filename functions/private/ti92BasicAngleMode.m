%=============================================================================
function angleMode = ti92BasicAngleMode()
  angleMode = 'RAD';
  if evalin('base', 'exist(''ti92__programFigure'', ''var'')') == 0
    return
  end
  fig = evalin('base', 'ti92__programFigure');
  if isgraphics(fig)
    state = fig.UserData;
    angleMode = state.angleMode;
  end
end
%=============================================================================
