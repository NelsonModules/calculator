%=============================================================================
function result = ti92HasProgramFigure()
  result = evalin('base', 'exist(''ti92__programFigure'', ''var'')') ~= 0;
  if result
    fig = evalin('base', 'ti92__programFigure');
    result = ~isempty(fig) && isgraphics(fig);
  end
end
%=============================================================================
