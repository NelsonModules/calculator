%=============================================================================
function fig = ti92ActiveProgramFigure()
  exists = evalin('base', 'exist(''ti92__programFigure'', ''var'')');
  if exists == 0
    error('calculator:Ti:programContextSystemOperationRequiresProgram', 'This system operation requires a program running in Ti.');
  end
  fig = evalin('base', 'ti92__programFigure');
  if isempty(fig) || ~isgraphics(fig)
    error('calculator:Ti:programContextActiveTiProgramWindow', 'The active Ti program window is no longer available.');
  end
end
%=============================================================================
